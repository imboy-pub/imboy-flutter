import importlib.util
import tempfile
import unittest
from pathlib import Path

SPEC = importlib.util.spec_from_file_location(
    "flutter_governance_controls",
    Path(__file__).parents[1] / "check_governance_controls.py",
)
guard = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(guard)


class GovernanceControlsTests(unittest.TestCase):
    def make_root(self, workflow=None):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        root = Path(tmp.name)
        (root / ".github/workflows").mkdir(parents=True)
        (root / ".github/workflows/quality.yml").write_text(
            workflow if workflow is not None else "\n".join(
                f"  {job}:\n    name: {job}\n    steps:\n      - run: echo ok"
                for job in sorted(guard.REQUIRED_JOBS)
            ),
            encoding="utf-8",
        )
        return root

    def test_required_jobs_present(self):
        self.assertEqual([], guard.workflow_errors(self.make_root()))

    def test_missing_required_job_fails(self):
        root = self.make_root("  flutter-analyze:\n    steps: []\n")
        errors = guard.workflow_errors(root)
        self.assertTrue(any("mandatory job missing" in e for e in errors), errors)

    def test_continue_on_error_fails(self):
        root = self.make_root("\n".join(
            f"  {job}:\n    steps:\n      - run: echo ok\n        continue-on-error: true"
            if job == "secrets-scan" else f"  {job}:\n    steps:\n      - run: echo ok"
            for job in sorted(guard.REQUIRED_JOBS)
        ))
        self.assertTrue(any("continue-on-error" in e for e in guard.workflow_errors(root)))

    def test_masked_success_fallback_fails(self):
        root = self.make_root("\n".join(
            f"  {job}:\n    steps:\n      - run: echo ok || true"
            if job == "secrets-scan" else f"  {job}:\n    steps:\n      - run: echo ok"
            for job in sorted(guard.REQUIRED_JOBS)
        ))
        self.assertTrue(any("success fallback" in e for e in guard.workflow_errors(root)))

    def test_test_deletion_requires_label_and_rationale(self):
        errors = guard.validate_approvals([("D", "test/unit_test/example_test.dart")], {"pull_request": {}})
        self.assertEqual(2, len(errors))
        event = {"pull_request": {
            "body": "Test assurance approval: @maintainer\\nTest assurance rationale: equivalent coverage retained",
        }}
        self.assertEqual([], guard.validate_approvals([("D", "test/unit_test/example_test.dart")], event))

    def test_baseline_update_requires_approval_and_record(self):
        changes = [("M", "scripts/quality/analyzer_ratchet_baseline.txt")]
        self.assertEqual(3, len(guard.validate_approvals(changes, {"pull_request": {}})))
        event = {"pull_request": {
            "labels": [{"name": "ratchet-baseline-approved"}],
            "body": "Baseline change record: FLUTTER-BASE-001\nBaseline update rationale: reviewed analyzer migration",
        }}
        self.assertEqual([], guard.validate_approvals(changes, event))

    def test_non_test_delete_does_not_require_test_assurance(self):
        self.assertEqual([], guard.validate_approvals([("D", "lib/feature.dart")], {"pull_request": {}}))


if __name__ == "__main__":
    unittest.main()
