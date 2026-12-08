import json
import tempfile
import unittest
from pathlib import Path

from scripts.quality.check_governance_adapter import (
    audit_workflow,
    coverage_thresholds,
    is_baseline,
    is_coverage_config,
    is_test,
)


class GovernanceAdapterTests(unittest.TestCase):
    def test_dart_unit_and_integration_tests_are_classified(self):
        self.assertTrue(is_test("test/service/message_test.dart"))
        self.assertTrue(is_test("integration_test/chat_flow_test.dart"))
        self.assertFalse(is_test("lib/service/message.dart"))

    def test_coverage_and_baseline_paths_are_classified(self):
        self.assertTrue(is_coverage_config("coverage/lcov.info"))
        self.assertTrue(is_coverage_config(".github/coverage.yaml"))
        self.assertTrue(is_baseline("scripts/quality/analyzer_ratchet_baseline.txt"))
        self.assertFalse(is_baseline("scripts/quality/README.md"))

    def test_coverage_threshold_parser_reads_numeric_limits(self):
        parsed = coverage_thresholds("coverage:\n  lines: 85\n  functions: 80\n")
        self.assertEqual(85.0, parsed[next(k for k in parsed if "lines" in k)])
        self.assertEqual(80.0, parsed[next(k for k in parsed if "functions" in k)])

    def test_missing_workflow_fails_closed(self):
        with tempfile.TemporaryDirectory() as tmp:
            errors = audit_workflow(Path(tmp))
            self.assertTrue(any("workflow is missing" in error for error in errors))

    def test_workflow_requires_core_quality_gates(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            path = root / ".github/workflows/quality.yml"
            path.parent.mkdir(parents=True)
            path.write_text("name: partial\njobs: {}\n", encoding="utf-8")
            errors = audit_workflow(root)
            self.assertGreaterEqual(len(errors), 4)

    def test_workflow_rejects_global_continue_on_error(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            path = root / ".github/workflows/quality.yml"
            path.parent.mkdir(parents=True)
            path.write_text(
                "flutter-analyze:\n"
                "  - Analyzer ratchet gate (whole-repo, zero baseline)\n"
                "  - File size ratchet gate (production 1200 / tests 2000)\n"
                "sqlite-migration-gate:\n"
                "  continue-on-error: true\n",
                encoding="utf-8",
            )
            errors = audit_workflow(root)
            self.assertTrue(any("continue-on-error" in error for error in errors))


if __name__ == "__main__":
    unittest.main()
