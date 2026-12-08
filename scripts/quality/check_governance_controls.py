#!/usr/bin/env python3
"""Fail-closed Flutter adapter for GOV-V2 NEW-06/07/08."""
from __future__ import annotations

import argparse
import json
import os
import re
import subprocess
from pathlib import Path

REQUIRED_JOBS = {
    "auto-test-framework",
    "sqlite-migration-gate",
    "flutter-analyze",
    "secrets-scan",
}
BASELINE_PATHS = {
    "scripts/quality/analyzer_ratchet_baseline.txt",
    "scripts/quality/analyze_baseline.txt",
    "scripts/quality/riverpod_lifecycle_baseline.txt",
    "scripts/quality/i18n_hardcoded_baseline.txt",
}
TEST_PARTS = {"test", "tests", "integration_test"}


def run_git(root: Path, *args: str) -> str:
    result = subprocess.run(
        ["git", "-C", str(root), *args],
        check=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True,
    )
    return result.stdout


def workflow_errors(root: Path) -> list[str]:
    path = root / ".github/workflows/quality.yml"
    if not path.is_file():
        return ["BLOCKED: mandatory quality workflow missing"]
    text = path.read_text(encoding="utf-8")
    errors: list[str] = []
    for job in sorted(REQUIRED_JOBS):
        match = re.search(rf"(?m)^  {re.escape(job)}:\s*$", text)
        if not match:
            errors.append(f"mandatory job missing: {job}")
            continue
        next_job = re.search(r"(?m)^  [A-Za-z0-9_-]+:\s*$", text[match.end():])
        block = text[match.start():match.end() + next_job.start()] if next_job else text[match.start():]
        if re.search(r"(?m)^\s+continue-on-error:\s*true\s*$", block):
            errors.append(f"{job}: continue-on-error bypass")
        if re.search(r"(?m)^\s+if:\s*\$\{\{\s*false\s*\}\}", block):
            errors.append(f"{job}: unconditional false condition")
        if re.search(r"\|\|\s*(?:true|echo\s+0|exit\s+0)\b", block):
            errors.append(f"{job}: shell success fallback may mask a mandatory check")
    return errors


def changed_paths(root: Path, base: str, head: str) -> list[tuple[str, str]]:
    raw = subprocess.run(
        ["git", "-C", str(root), "diff", "--name-status", "-z", f"{base}...{head}"],
        check=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
    ).stdout
    fields = [x.decode("utf-8") for x in raw.split(b"\0") if x]
    result: list[tuple[str, str]] = []
    i = 0
    while i < len(fields):
        status = fields[i]
        i += 1
        if i >= len(fields):
            raise RuntimeError("incomplete git diff output")
        if status.startswith(("R", "C")):
            if i + 1 >= len(fields):
                raise RuntimeError("incomplete rename/copy diff record")
            result.extend([( "D", fields[i]), ("A", fields[i + 1])])
            i += 2
        else:
            result.append((status, fields[i]))
            i += 1
    return result


def is_test(path: str) -> bool:
    p = path.replace("\\", "/")
    name = Path(p).name.lower()
    return name.startswith("test_") or name == "governance_controls_regression.py" or bool(TEST_PARTS.intersection(p.split("/"))) or name.endswith(("_test.dart", ".test.dart", ".spec.dart"))


def validate_approvals(changes: list[tuple[str, str]], event: dict | None) -> list[str]:
    pr = (event or {}).get("pull_request") or {}
    labels = {x.get("name", "") for x in pr.get("labels", []) if isinstance(x, dict)}
    body = str(pr.get("body") or "")
    deleted_tests = {p for status, p in changes if status.startswith("D") and is_test(p)}
    baselines = {p for _, p in changes if p in BASELINE_PATHS}
    errors: list[str] = []
    if deleted_tests:
        if "test-assurance-approved" not in labels:
            errors.append("test deletion requires test-assurance-approved label")
        if not re.search(r"Test assurance rationale:\s*\S", body):
            errors.append("test deletion requires Test assurance rationale")
    if baselines:
        if "ratchet-baseline-approved" not in labels:
            errors.append("baseline change requires ratchet-baseline-approved label")
        if not re.search(r"Baseline change record:\s*[A-Z0-9_-]+", body):
            errors.append("baseline change requires Baseline change record ID")
        if not re.search(r"Baseline update rationale:\s*\S", body):
            errors.append("baseline change requires Baseline update rationale")
    return errors


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repo-root", type=Path, default=Path("."))
    args = parser.parse_args()
    root = args.repo_root.resolve()
    errors = workflow_errors(root)
    event_name = os.getenv("GITHUB_EVENT_NAME", "").strip()
    base = os.getenv("BASE_SHA", "").strip()
    head = os.getenv("HEAD_SHA", "").strip()
    if event_name == "pull_request" and (not base or not head):
        errors.append("BLOCKED: pull_request requires BASE_SHA and HEAD_SHA")
    elif bool(base) != bool(head):
        errors.append("BLOCKED: BASE_SHA and HEAD_SHA must both be set or absent")
    elif base and head:
        try:
            for revision in (base, head):
                run_git(root, "rev-parse", "--verify", f"{revision}^{{commit}}")
            changes = changed_paths(root, base, head)
            event_file = os.getenv("GITHUB_EVENT_PATH", "").strip()
            if event_name == "pull_request" and not event_file:
                errors.append("BLOCKED: GITHUB_EVENT_PATH is required for PR approval checks")
            else:
                event = json.loads(Path(event_file).read_text(encoding="utf-8")) if event_file else None
                errors.extend(validate_approvals(changes, event))
        except (OSError, subprocess.CalledProcessError, RuntimeError, json.JSONDecodeError) as exc:
            errors.append(f"BLOCKED: change audit incomplete: {exc}")
    elif event_name == "pull_request":
        errors.append("BLOCKED: pull_request change audit cannot run without revisions")
    if errors:
        for error in errors:
            print(f"FAIL: {error}")
        return 1
    print("Flutter GOV-V2 controls PASS: required workflow audit and change approvals valid.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
