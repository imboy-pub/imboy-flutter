from __future__ import annotations

import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT))
from scripts.checks.check_script_layout import validate_paths  # noqa: E402


class ScriptLayoutTest(unittest.TestCase):
    def test_current_root_entries_are_allowed(self):
        paths = [
            "scripts/README.md",
            "scripts/AGENTS.md",
            "scripts/auto_test.py",
            "scripts/buildapp.sh",
        ]
        root_files = ["README.md", "AGENTS.md", "auto_test.py", "buildapp.sh"]
        self.assertEqual(validate_paths(paths, root_files), [])

    def test_unapproved_root_file_is_rejected(self):
        errors = validate_paths(
            ["scripts/README.md", "scripts/new_helper.py"],
            ["README.md", "new_helper.py"],
        )
        self.assertTrue(any("not allowlisted" in item for item in errors))

    def test_tests_must_not_live_under_scripts(self):
        for path in (
            "scripts/auto_test_lib/new_test.py",
            "scripts/testing/test_new_gate.sh",
        ):
            with self.subTest(path=path):
                errors = validate_paths([path], ["auto_test.py"])
                self.assertTrue(any("test code must live" in item for item in errors))

    def test_legacy_buildapp_paths_are_rejected(self):
        errors = validate_paths(
            ["scripts/buildapp_test.sh"],
            ["auto_test.py"],
        )
        self.assertTrue(any("legacy path still tracked" in item for item in errors))


if __name__ == "__main__":
    unittest.main()
