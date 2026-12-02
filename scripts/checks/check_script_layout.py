#!/usr/bin/env python3
"""Enforce the Flutter repository's scripts layout contract (stdlib only)."""
from __future__ import annotations

import subprocess
import sys
from pathlib import Path
from typing import Iterable

ROOT = Path(__file__).resolve().parents[2]
SCRIPTS = ROOT / "scripts"

ALLOWED_ROOT_FILES = frozenset({
    "README.md", "AGENTS.md",
    "apply_brand.dart", "auto_test.py", "auto_test_device_shard.py",
    "build_android_apk.sh", "build_ios.sh", "build_play_aab.sh",
    "build_vodozemac_web.sh", "buildapp.sh", "capture_integration_screenshots.py",
    "check_auto_test_framework.sh", "check_boundaries.dart",
    "check_flyer_chat_hosted.py", "check_play_release.sh", "check_pr_dco.sh",
    "check_sdk_compatibility.py", "check_web_delivery_config.py",
    "gemini_vision_adapter.py", "generate_error_code.dart",
    "mc22_owned_coordinator.py", "oa_native_sso_gate.py",
    "oa_webview_macos_session_gate.py", "oa_webview_native_session_gate.py",
    "oneclick_login_e2e.sh", "pre_push_gate.sh", "qa_personal_history_web.mjs",
    "regen_protobuf.sh", "requirements-tooling.txt", "run_all_integration_tests.sh",
    "run_cross_platform_e2ee_group_interop.sh", "run_cross_platform_e2ee_interop.sh",
    "run_demo_flows.sh", "run_e2ee_suite.sh", "run_kill_replay.sh",
    "run_sqlite_migration_gate.sh", "run_test_suite.sh", "sbom_check.sh",
    "setup_test_data.sh", "test.env", "verify_web_shell.sh",
})

REQUIRED_PATHS = (
    "scripts/README.md",
    "scripts/AGENTS.md",
    "scripts/buildapp.sh",
    "scripts/build/buildapp/scheme_tools.py",
    "scripts/build/buildapp/ios_app_group_tools.py",
    "scripts/build/buildapp/png_tools.py",
    "scripts/build/buildapp/device_evidence.py",
    "test/tooling/buildapp/run.sh",
    "test/tooling/buildapp/fixture.sh",
    "test/tooling/buildapp/test_ios_app_group.py",
    "test/tooling/buildapp/test_manifest.py",
    "test/tooling/buildapp/test_device_evidence.py",
    "test/tooling/auto_test/test_platform_gate.py",
    "test/tooling/auto_test/test_capture_integrity.py",
    "test/tooling/qa/test_mc22_owned_coordinator.py",
    "docs/build/customer-build.md",
)

FORBIDDEN_PATHS = (
    "scripts/buildapp.md",
    "scripts/buildapp_fixture.sh",
    "scripts/buildapp_test.sh",
    "scripts/buildapp_device_evidence.py",
    "scripts/buildapp_ios_app_group_tools.py",
    "scripts/buildapp_ios_app_group_test.py",
    "scripts/buildapp_manifest_test.py",
    "scripts/buildapp_png_tools.py",
    "scripts/buildapp_scheme_tools.py",
    "scripts/auto_test_lib/auto_test_platform_gate_test.py",
    "scripts/auto_test_lib/capture_integrity_test.py",
    "scripts/test_mc22_owned_coordinator.py",
    "test/tooling/test_buildapp_device_evidence.py",
)


def is_test_path(path: str) -> bool:
    name = Path(path).name
    return path != "scripts/auto_test.py" and (
        name.startswith("test_") or "_test." in name
    )


def validate_paths(paths: Iterable[str], root_files: Iterable[str]) -> list[str]:
    tracked = set(paths)
    actual_root = set(root_files)
    errors: list[str] = []

    for name in sorted(actual_root - ALLOWED_ROOT_FILES):
        errors.append(f"scripts root entry is not allowlisted: scripts/{name}")
    for path in sorted(tracked):
        if path.startswith("scripts/") and is_test_path(path):
            errors.append(f"test code must live under test/tooling, not scripts: {path}")

    for path in FORBIDDEN_PATHS:
        if path in tracked:
            errors.append(f"legacy path still tracked: {path}")

    return errors


def main() -> int:
    result = subprocess.run(
        ["git", "ls-files", "-z"], cwd=ROOT, check=False,
        stdout=subprocess.PIPE, stderr=subprocess.PIPE,
    )
    if result.returncode != 0:
        print(result.stderr.decode("utf-8", "replace"), file=sys.stderr)
        return 2
    tracked = [p.decode("utf-8") for p in result.stdout.split(b"\0") if p]
    root_files = [
        p.name for p in SCRIPTS.iterdir()
        if p.is_file() and not p.name.startswith(".")
    ]
    errors = validate_paths(tracked, root_files)
    tracked_set = set(tracked)
    for candidate in SCRIPTS.rglob("*"):
        if not candidate.is_file():
            continue
        relative = candidate.relative_to(ROOT).as_posix()
        if is_test_path(relative) and relative not in tracked_set:
            errors.append(f"untracked test code must not live under scripts: {relative}")
    for relative in REQUIRED_PATHS:
        if not (ROOT / relative).is_file():
            errors.append(f"required governance path missing: {relative}")

    if errors:
        print("Script layout check FAILED:", file=sys.stderr)
        for error in errors:
            print(f"- {error}", file=sys.stderr)
        return 1
    print("Script layout check PASS: root allowlist, test isolation and required paths verified.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
