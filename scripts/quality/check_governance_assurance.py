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
    event_name = os.getenv("GITHUB_EVENT_NAME", "")
    base, head = os.getenv("BASE_SHA", ""), os.getenv("HEAD_SHA", "")
    if event_name != "pull_request":
        print("Governance assurance gate: skipped (not a pull_request event).")
        return 0
    if not base or not head:
        print("BLOCKED: BASE_SHA and HEAD_SHA are required for pull_request.", flush=True)
        return 1
    event_path = os.getenv("GITHUB_EVENT_PATH", "")
    if not event_path:
        print("BLOCKED: GITHUB_EVENT_PATH is required for approval checks.", flush=True)
        return 1
    try:
        for revision in (base, head):
            run_git(root, "rev-parse", "--verify", f"{revision}^{{commit}}")
        event = json.loads(Path(event_path).read_text(encoding="utf-8"))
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
