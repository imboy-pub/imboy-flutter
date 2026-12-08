#!/usr/bin/env python3
"""Flutter-local NEW-06/07/08 governance adapter. Fail closed on incomplete PR evidence."""
from __future__ import annotations

import argparse
import json
import re
import subprocess
from pathlib import Path

TEST_SUFFIXES = ("_test.dart",)
TEST_DIRS = {"test", "integration_test"}
BASELINE_MARKERS = ("baseline",)
COVERAGE_NAMES = {"lcov.info", "coverage.yaml", ".coveragerc", "codecov.yml"}


def git(root: Path, *args: str) -> str:
    return subprocess.run(
        ["git", "-C", str(root), *args], check=True, text=True,
        stdout=subprocess.PIPE, stderr=subprocess.PIPE,
    ).stdout


def changed_paths(root: Path, base: str, head: str) -> list[tuple[str, str]]:
    raw = git(root, "diff", "--name-status", "-z", "--find-renames", f"{base}...{head}")
    fields = raw.split("\0")
    result: list[tuple[str, str]] = []
    i = 0
    while i < len(fields) and fields[i]:
        status = fields[i]
        i += 1
        if status.startswith(("R", "C")):
            result.extend([("D", fields[i]), ("A", fields[i + 1])])
            i += 2
        else:
            result.append((status, fields[i]))
            i += 1
    return result


def is_test(path: str) -> bool:
    p = path.replace("\\", "/")
    parts = p.split("/")
    return any(part in TEST_DIRS for part in parts) and p.endswith(TEST_SUFFIXES)


def is_baseline(path: str) -> bool:
    p = path.replace("\\", "/").lower()
    name = Path(p).name
    return "scripts/quality/" in p and any(marker in name for marker in BASELINE_MARKERS)


def is_coverage_config(path: str) -> bool:
    p = path.replace("\\", "/").lower()
    name = Path(p).name
    return "coverage" in p or name in COVERAGE_NAMES


def removed_test_assurance(root: Path, base: str, head: str, changes: list[tuple[str, str]]) -> list[str]:
    findings = [path for status, path in changes if status == "D" and is_test(path)]
    modified = [path for status, path in changes if status == "M" and is_test(path)]
    if modified:
        diff = git(root, "diff", "--unified=0", f"{base}...{head}", "--", *modified)
        patterns = (
            r"^-(?!-).*\b(?:skip|skipIf|skipUnless)\s*:",
            r"^-(?!-).*\b(?:expect|expectLater|verify)\s*\(",
            r"^-(?!-).*\btest(?:Widgets)?\s*\(",
        )
        for line in diff.splitlines():
            if any(re.search(pattern, line) for pattern in patterns):
                findings.append("removed assertion/skip marker in modified test")
                break
    return findings


def audit_workflow(root: Path) -> list[str]:
    workflow = root / ".github/workflows/quality.yml"
    if not workflow.is_file():
        return ["BLOCKED: required quality workflow is missing"]
    text = workflow.read_text(encoding="utf-8")
    required = (
        "flutter-analyze:",
        "Analyzer ratchet gate (whole-repo, zero baseline)",
        "File size ratchet gate (production 1200 / tests 2000)",
        "sqlite-migration-gate:",
    )
    errors = [f"required gate mapping missing: {item}" for item in required if item not in text]
    if re.search(r"(?m)^\s*continue-on-error:\s*true\s*$", text):
        errors.append("workflow contains continue-on-error; review required gates for silent bypass")
    return errors


def changed_file_text(root: Path, revision: str, path: str) -> str:
    return git(root, "show", f"{revision}:{path}")


def coverage_thresholds(text: str) -> dict[str, float]:
    values: dict[str, float] = {}
    patterns = (
        r"(?m)^\s*(?:lines|functions|branches|statements)\s*[:=]\s*([0-9]+(?:\.[0-9]+)?)",
        r"(?m)^\s*(?:threshold|minimum|coverage)\s*[:=]\s*([0-9]+(?:\.[0-9]+)?)",
    )
    for pattern in patterns:
        for match in re.finditer(pattern, text):
            key = f"{pattern}:{match.start()}"
            values[key] = float(match.group(1))
    return values


def coverage_was_lowered(root: Path, base: str, head: str, paths: list[str]) -> list[str]:
    errors: list[str] = []
    for path in paths:
        try:
            before = coverage_thresholds(changed_file_text(root, base, path))
            after = coverage_thresholds(changed_file_text(root, head, path))
        except subprocess.CalledProcessError:
            continue
        if before and after and len(before) == len(after):
            for key, old in before.items():
                new = after.get(key)
                if new is not None and new < old:
                    errors.append(f"coverage threshold lowered in {path}: {old} -> {new}")
    return errors


def audit(root: Path, base: str | None, head: str | None, event_path: str | None) -> list[str]:
    errors = audit_workflow(root)
    if not base or not head:
        return errors + ["BLOCKED: BASE_SHA and HEAD_SHA are required for PR governance audit"]
    try:
        for revision in (base, head):
            git(root, "rev-parse", "--verify", f"{revision}^{{commit}}")
        changes = changed_paths(root, base, head)
    except (subprocess.CalledProcessError, OSError) as exc:
        return errors + [f"BLOCKED: cannot resolve PR revisions/diff: {exc}"]

    if not event_path:
        return errors + ["BLOCKED: GitHub event payload is required"]
    try:
        event = json.loads(Path(event_path).read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        return errors + [f"BLOCKED: cannot read GitHub event payload: {exc}"]
    pr = event.get("pull_request")
    if not isinstance(pr, dict):
        return errors + ["BLOCKED: event payload does not contain pull_request"]
    labels = {x.get("name") for x in pr.get("labels", []) if isinstance(x, dict)}
    body = str(pr.get("body") or "")

    test_findings = removed_test_assurance(root, base, head, changes)
    coverage_changes = [p for _, p in changes if is_coverage_config(p)]
    errors.extend(coverage_was_lowered(root, base, head, coverage_changes))
    deleted_tests = [p for status, p in changes if status == "D" and is_test(p)]
    if test_findings or coverage_changes or deleted_tests:
        if "test-assurance-approved" not in labels:
            errors.append("test assurance change requires maintainer label test-assurance-approved")
        if not re.search(r"Test assurance rationale:\s*\S", body):
            errors.append("test assurance change requires non-empty Test assurance rationale")

    baselines = [p for _, p in changes if is_baseline(p)]
    if baselines:
        if "ratchet-baseline-approved" not in labels:
            errors.append("ratchet baseline change requires maintainer label ratchet-baseline-approved")
        required = ("Baseline change record:", "Baseline before/after evidence:", "Baseline generator:")
        for field in required:
            if field not in body:
                errors.append(f"baseline change requires PR body field {field!r}")
    return errors


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repo-root", type=Path, default=Path("."))
    parser.add_argument("--base", required=True)
    parser.add_argument("--head", required=True)
    parser.add_argument("--event", required=True)
    args = parser.parse_args()
    errors = audit(args.repo_root.resolve(), args.base, args.head, args.event)
    if errors:
        for error in errors:
            print(f"FAIL: {error}")
        return 1
    print("Flutter GOV-V2 NEW-06/07/08 adapter PASS")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
