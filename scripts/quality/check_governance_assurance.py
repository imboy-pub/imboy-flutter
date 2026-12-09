#!/usr/bin/env python3
"""Fail-closed PR test-assurance and ratchet-baseline approval checks for Flutter."""
from __future__ import annotations

import argparse
import json
import os
import re
import subprocess
from pathlib import Path

import yaml

LEDGER = "docs/governance/baseline-change-records.yml"
BASELINE_NAMES = {
    "analyze_baseline.txt",
    "analyzer_ratchet_baseline.txt",
    "file_size_baseline.txt",
    "i18n_hardcoded_baseline.txt",
    "riverpod_lifecycle_baseline.txt",
}
TEST_DIRS = {"test", "tests", "integration_test", "integration_tests", "__tests__", "spec", "specs"}
ASSERTION = re.compile(
    r"(?:"
    r"\b(?:expect|expectLater|expectAsync[0-9]*|assert|fail|throwsA|verify|verifyNever|verifyInOrder)\s*\("
    r"|\b(?:assert[A-Za-z_0-9]*|verify[A-Za-z_0-9]*)\s*\("
    r"|\b(?:test|testWidgets|group|setUp|tearDown)\s*\([^,\n]*,\s*skip\s*:"
    r"|\bskip\s*:\s*(?:true|['\"](?:true|skip|todo))"
    r"|\b(?:expect|assert|verify|fail)\s*;"
    r")"
)


def run_git(root: Path, *args: str) -> bytes:
    return subprocess.run(
        ["git", "-C", str(root), *args], check=True,
        stdout=subprocess.PIPE, stderr=subprocess.PIPE,
    ).stdout


def changed_paths(root: Path, base: str, head: str) -> list[tuple[str, str]]:
    raw = run_git(root, "diff", "--name-status", "-z", "--find-renames", f"{base}...{head}")
    if raw and not raw.endswith(b"\0"):
        raise RuntimeError("incomplete git diff output")
    fields = [item.decode("utf-8") for item in raw.split(b"\0") if item]
    changes: list[tuple[str, str]] = []
    i = 0
    while i < len(fields):
        status = fields[i]
        i += 1
        if status.startswith(("R", "C")):
            if i + 1 >= len(fields):
                raise RuntimeError("incomplete rename/copy record")
            changes.extend([("D", fields[i]), ("A", fields[i + 1])])
            i += 2
        else:
            if i >= len(fields):
                raise RuntimeError("incomplete diff record")
            changes.append((status, fields[i]))
            i += 1
    return changes


def is_test(path: str) -> bool:
    normalized = path.replace("\\", "/")
    name = Path(normalized).name.lower()
    return (
        any(part.lower() in TEST_DIRS for part in normalized.split("/"))
        or name.startswith("test_")
        or name.endswith(("_test.dart", "_test.py", ".test.dart", ".spec.dart",
                          ".test.py", ".spec.py", ".test.ts", ".spec.ts",
                          ".test.tsx", ".spec.tsx", ".test.js", ".spec.js"))
    )


def is_coverage_config(path: str) -> bool:
    normalized = path.replace("\\", "/").lower()
    name = Path(normalized).name
    return (
        "coverage" in normalized
        or name in {".coveragerc", ".nycrc", ".nycrc.json", "codecov.yml", "codecov.yaml"}
        or name.startswith(("vitest.config.", "jest.config."))
    )


def is_baseline(path: str) -> bool:
    normalized = path.replace("\\", "/")
    name = Path(normalized).name.lower()
    if name in BASELINE_NAMES:
        return True
    if normalized.startswith("scripts/quality/") and "baseline" in name:
        return True
    return name.endswith((".baseline", ".baseline.txt", ".baseline.json", ".baseline.tsv"))


def workflow_errors(root: Path) -> list[str]:
    """Verify mandatory workflow jobs cannot be silently skipped or made green."""
    workflow_path = root / ".github/workflows/quality.yml"
    if not workflow_path.is_file():
        return ["BLOCKED: mandatory quality workflow is missing"]
    try:
        document = yaml.safe_load(workflow_path.read_text(encoding="utf-8"))
    except (OSError, yaml.YAMLError) as exc:
        return [f"BLOCKED: quality workflow is unreadable or invalid YAML: {exc}"]
    jobs = document.get("jobs") if isinstance(document, dict) else None
    if not isinstance(jobs, dict):
        return ["BLOCKED: quality workflow has no jobs mapping"]

    required = {
        "auto-test-framework",
        "sqlite-migration-gate",
        "flutter-analyze",
        "secrets-scan",
        "governance-assurance",
    }
    errors: list[str] = []
    for name in sorted(required):
        job = jobs.get(name)
        if not isinstance(job, dict):
            errors.append(f"mandatory quality job missing: {name}")
            continue
        if job.get("continue-on-error") is True:
            errors.append(f"{name}: job-level continue-on-error bypass")
        condition = str(job.get("if", "")).strip().lower()
        if condition in {"false", "${{ false }}", "${{ 0 }}"}:
            errors.append(f"{name}: unconditional false job condition")
        steps = job.get("steps")
        if not isinstance(steps, list) or not steps:
            errors.append(f"{name}: steps are missing or unreadable")
            continue
        for index, step in enumerate(steps):
            if not isinstance(step, dict):
                errors.append(f"{name}: malformed step at index {index}")
                continue
            label = str(step.get("name") or step.get("id") or index)
            if step.get("continue-on-error") is True:
                errors.append(f"{name}/{label}: step-level continue-on-error bypass")
            step_if = str(step.get("if", "")).strip().lower()
            if step_if in {"false", "${{ false }}", "${{ 0 }}"}:
                errors.append(f"{name}/{label}: unconditional false step condition")
            command = step.get("run")
            if isinstance(command, str):
                fallback = re.search(r"\|\|\s*(?:true|echo\s+0|exit\s+0)\b", command)
                if fallback and not re.search(r"\bexit\s+[12]\b", command[fallback.end():]):
                    errors.append(f"{name}/{label}: shell success fallback may mask failure")
    if "governance-assurance" in jobs:
        steps = jobs["governance-assurance"].get("steps", [])
        commands = "\n".join(
            str(step.get("run", "")) for step in steps if isinstance(step, dict)
        )
        if "check_governance_assurance.py" not in commands:
            errors.append("governance-assurance job does not invoke the authoritative checker")
    errors.extend(gitcode_workflow_errors(root))
    return errors



def normalize_pr_event(payload: dict) -> dict | None:
    """Normalize documented GitHub and AtomGit/GitCode PR/MR event payloads."""
    if not isinstance(payload, dict):
        return None
    pr = payload.get("pull_request")
    if isinstance(pr, dict):
        labels, body = pr.get("labels"), pr.get("body")
    else:
        attrs = payload.get("object_attributes")
        if not isinstance(attrs, dict):
            return None
        labels, body = payload.get("labels"), attrs.get("description")
    if not isinstance(labels, list) or not isinstance(body, str):
        return None
    normalized = []
    for item in labels:
        if isinstance(item, str) and item.strip():
            normalized.append({"name": item.strip()})
        elif isinstance(item, dict):
            name = item.get("name") or item.get("title")
            if isinstance(name, str) and name.strip():
                normalized.append({"name": name.strip()})
    return {"pull_request": {"labels": normalized, "body": body}}


def event_revisions(payload: dict) -> tuple[str, str]:
    """Read immutable PR base/head SHAs from documented AtomGit event payloads."""
    pr = payload.get("pull_request") if isinstance(payload, dict) else None
    if isinstance(pr, dict):
        base = pr.get("base") if isinstance(pr.get("base"), dict) else {}
        head = pr.get("head") if isinstance(pr.get("head"), dict) else {}
        return str(base.get("sha") or ""), str(head.get("sha") or "")
    attrs = payload.get("object_attributes") if isinstance(payload, dict) else None
    if isinstance(attrs, dict):
        base_obj = attrs.get("target_branch_commit")
        head_obj = attrs.get("last_commit")
        base = payload.get("git_target_branch_commit_no") or (
            base_obj.get("id") if isinstance(base_obj, dict) else ""
        )
        head = payload.get("git_commit_no") or (
            head_obj.get("id") if isinstance(head_obj, dict) else ""
        )
        return str(base or ""), str(head or "")
    return "", ""


def gitcode_workflow_errors(root: Path) -> list[str]:
    """Require the GitCode analyzer and GOV-V2 jobs to remain wired and fail-closed."""
    file = root / ".gitcode/workflows/quality.yml"
    if not file.is_file():
        return ["BLOCKED: GitCode quality workflow missing"]
    try:
        workflow = yaml.safe_load(file.read_text(encoding="utf-8"))
    except (OSError, yaml.YAMLError) as exc:
        return [f"BLOCKED: GitCode quality workflow invalid: {exc}"]
    jobs = workflow.get("jobs") if isinstance(workflow, dict) else None
    if not isinstance(jobs, dict):
        return ["BLOCKED: GitCode quality workflow has no jobs mapping"]
    errors: list[str] = []
    # PyYAML's YAML 1.1 parser resolves the unquoted key "on" as True.
    triggers = workflow.get("on", workflow.get(True))
    pr = triggers.get("pull_request") if isinstance(triggers, dict) else None
    types = pr.get("types") if isinstance(pr, dict) else None
    if not isinstance(types, list) or not all(
        action in types for action in ("open", "update", "reopen", "labeled", "unlabeled")
    ):
        errors.append("GitCode pull_request must subscribe to open, update, reopen, labeled and unlabeled")
    for name in ("analyzer-ratchet", "file-size-ratchet", "governance-assurance"):
        job = jobs.get(name)
        if not isinstance(job, dict):
            errors.append(f"GitCode mandatory job missing: {name}")
            continue
        if job.get("continue-on-error") is True:
            errors.append(f"GitCode {name}: job-level continue-on-error bypass")
        steps = job.get("steps")
        if not isinstance(steps, list) or not steps:
            errors.append(f"GitCode {name}: mandatory steps missing")
            continue
        run_steps = []
        for index, step in enumerate(steps):
            if not isinstance(step, dict):
                errors.append(f"GitCode {name}: malformed step {index}")
                continue
            if step.get("continue-on-error") is True:
                errors.append(f"GitCode {name}: step {index} has continue-on-error bypass")
            command = step.get("run")
            if isinstance(command, str):
                run_steps.append(step)
                if re.search(r"\|\|\s*(?:true|echo\s+0|exit\s+0)\b", command):
                    errors.append(f"GitCode {name}: step {index} may mask failure")
        if name == "governance-assurance":
            if not any(re.search(
                r"^\s*python3\s+-m\s+unittest\s+discover\b[^\n]*\btest_governance_assurance\.py\b",
                step["run"], re.MULTILINE
            ) for step in run_steps):
                errors.append(f"GitCode {name} missing governance regression tests")
            invocation = r"^\s*python3\s+scripts/quality/check_governance_assurance\.py(?:\s|$)"
        elif name == "file-size-ratchet":
            invocation = r"^\s*bash\s+scripts/quality/check_file_size_ratchet\.sh(?:\s|$)"
        else:
            continue
        checker_steps = [step for step in run_steps if re.search(invocation, step["run"], re.MULTILINE)]
        if not checker_steps:
            errors.append(f"GitCode {name} does not invoke its authoritative checker")
        for step in checker_steps:
            env = step.get("env")
            for variable, expression in (
                ("ATOMGIT_EVENT_NAME", "${{ atomgit.event_name }}"),
                ("ATOMGIT_EVENT_PATH", "${{ atomgit.event_path }}"),
            ):
                if not isinstance(env, dict) or env.get(variable) != expression:
                    errors.append(f"GitCode {name} checker step missing {variable} binding")
    return errors


def removed_test_assurance(root: Path, base: str, head: str,
                           changes: list[tuple[str, str]]) -> bool:
    modified = [path for status, path in changes if status == "M" and is_test(path)]
    if not modified:
        return False
    diff = run_git(root, "diff", "--unified=0", f"{base}...{head}", "--", *modified).decode("utf-8")
    for line in diff.splitlines():
        if line.startswith("-") and not line.startswith("---") and ASSERTION.search(line[1:]):
            return True
    return False


def blob_sha(root: Path, revision: str, path: str) -> str | None:
    result = subprocess.run(
        ["git", "-C", str(root), "rev-parse", "--verify", f"{revision}:{path}"],
        stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True,
    )
    return result.stdout.strip() if result.returncode == 0 else None


def validate_baseline_record(root: Path, changed: set[str], body: str,
                             base: str, head: str) -> list[str]:
    ids = re.findall(r"(?im)^\s*Baseline change record:\s*([A-Z][A-Z0-9_-]+)\s*$", body)
    if len(ids) != 1:
        return ["baseline changes require exactly one 'Baseline change record: <ID>'"]
    ledger_path = root / LEDGER
    try:
        ledger = yaml.safe_load(ledger_path.read_text(encoding="utf-8"))
    except (OSError, yaml.YAMLError) as exc:
        return [f"baseline ledger unavailable or invalid: {exc}"]
    if not isinstance(ledger, dict) or ledger.get("schema_version") != 2 or not isinstance(ledger.get("records"), list):
        return ["baseline ledger must use schema_version 2 and a records list"]
    records = ledger["records"]
    if any(not isinstance(item, dict) for item in records):
        return ["baseline ledger contains a malformed record"]
    all_ids = [item.get("id") for item in records]
    if any(not isinstance(value, str) or not value for value in all_ids) or len(all_ids) != len(set(all_ids)):
        return ["baseline record IDs must be non-empty and unique"]
    selected = [item for item in records if item.get("id") == ids[0]]
    if len(selected) != 1:
        return [f"baseline record {ids[0]} must exist exactly once"]
    record = selected[0]
    required = ("files", "reason", "linked_issue", "owner", "reviewer",
                "before_commit_sha", "before_blob_shas", "after_blob_shas",
                "generated_by", "summary")
    errors = [f"baseline record missing {key}" for key in required if not record.get(key)]
    files = record.get("files")
    if not isinstance(files, list) or not all(isinstance(item, str) and item for item in files):
        errors.append("baseline record files must be a list of exact paths")
        declared: set[str] = set()
    else:
        declared = set(files)
        if len(declared) != len(files):
            errors.append("baseline record files must not contain duplicates")
    if declared != changed:
        errors.append(
            f"baseline record files must exactly match changed baselines "
            f"(missing={sorted(changed-declared)}, unexpected={sorted(declared-changed)})"
        )
    if record.get("before_commit_sha") != base:
        errors.append("baseline record before_commit_sha must equal PR base commit")
    for field, revision in (("before_blob_shas", base), ("after_blob_shas", head)):
        mapping = record.get(field)
        if not isinstance(mapping, dict) or set(mapping) != declared:
            errors.append(f"{field} must map every declared baseline path exactly once")
            continue
        for path in sorted(declared):
            expected = mapping.get(path)
            actual = blob_sha(root, revision, path)
            if expected == "ABSENT":
                if actual is not None:
                    errors.append(f"{field}[{path}] says ABSENT but the file exists")
            elif not isinstance(expected, str) or not re.fullmatch(r"[0-9a-f]{40}", expected):
                errors.append(f"{field}[{path}] must be a Git blob SHA or ABSENT")
            elif actual != expected:
                errors.append(f"{field}[{path}] does not match {revision}:{path}")
    return errors


def validate(root: Path, changes: list[tuple[str, str]], event: dict,
             base: str, head: str, assertions_removed: bool) -> list[str]:
    pr = event.get("pull_request")
    if not isinstance(pr, dict):
        return ["BLOCKED: pull_request event payload is missing"]
    labels = {
        item.get("name", "") for item in pr.get("labels", [])
        if isinstance(item, dict)
    }
    body = str(pr.get("body") or "")
    deleted_tests = {path for status, path in changes if status == "D" and is_test(path)}
    coverage_configs = {path for _, path in changes if is_coverage_config(path)}
    baselines = {path for _, path in changes if is_baseline(path)}
    changed = {path for _, path in changes}
    errors: list[str] = []

    if deleted_tests or assertions_removed or coverage_configs:
        if "test-assurance-approved" not in labels:
            errors.append("test deletion/assertion removal requires maintainer label test-assurance-approved")
        if not re.search(r"(?im)^\s*Test assurance rationale:\s*\S+", body):
            errors.append("test deletion/assertion removal requires Test assurance rationale")

    if LEDGER in changed and not baselines:
        errors.append("baseline ledger cannot change without a matching protected baseline file")
    if baselines:
        if "ratchet-baseline-approved" not in labels:
            errors.append("baseline change requires maintainer label ratchet-baseline-approved")
        errors.extend(validate_baseline_record(root, baselines, body, base, head))
    return errors


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repo-root", type=Path, default=Path("."))
    args = parser.parse_args()
    root = args.repo_root.resolve()
    errors = workflow_errors(root)
    event_name = (os.getenv("GITHUB_EVENT_NAME") or os.getenv("ATOMGIT_EVENT_NAME") or "").strip().lower()
    event_path = os.getenv("GITHUB_EVENT_PATH") or os.getenv("ATOMGIT_EVENT_PATH") or ""
    pr_event = event_name in {
        "pull_request", "pull_request_target", "merge_request",
        "merge_request_target", "mr", "pull request",
    }
    if event_name in {"push", "push_hook", "manual", "workflow_dispatch", "schedule", "scheduler"}:
        if errors:
            for error in errors:
                print(f"FAIL: {error}")
            return 1
        print("Governance assurance gate: skipped PR approvals for non-PR event; workflow wiring audited.")
        return 0
    if not pr_event:
        print("BLOCKED: unrecognized or missing PR event name.", flush=True)
        return 1
    if not event_path:
        print("BLOCKED: PR event payload path is required (GITHUB_EVENT_PATH/ATOMGIT_EVENT_PATH).", flush=True)
        return 1
    try:
        payload = json.loads(Path(event_path).read_text(encoding="utf-8"))
        event = normalize_pr_event(payload)
        if event is None:
            raise RuntimeError("PR payload has no documented pull_request or object_attributes approval context")
        base = os.getenv("BASE_SHA", "").strip()
        head = os.getenv("HEAD_SHA", "").strip()
        payload_base, payload_head = event_revisions(payload)
        base = base or payload_base
        head = head or payload_head
        if not all(re.fullmatch(r"[0-9a-f]{40}", rev) for rev in (base, head)):
            raise RuntimeError("PR payload is missing immutable base/head commit SHAs")
        for revision in (base, head):
            run_git(root, "rev-parse", "--verify", f"{revision}^{{commit}}")
        changes = changed_paths(root, base, head)
        assertion_removed = removed_test_assurance(root, base, head, changes)
        print(
            "Test assurance audit: "
            f"deleted_tests={sorted(p for status,p in changes if status == 'D' and is_test(p))}, "
            f"removed_assertions_or_skip_markers={assertion_removed}"
        )
        errors.extend(validate(root, changes, event, base, head, assertion_removed))
    except (OSError, subprocess.CalledProcessError, RuntimeError,
            UnicodeDecodeError, json.JSONDecodeError) as exc:
        errors = [f"BLOCKED: audit incomplete: {exc}"]
    if errors:
        for error in errors:
            print(f"FAIL: {error}")
        return 1
    print("Flutter governance assurance gate PASS.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
