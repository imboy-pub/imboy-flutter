"""Regression tests for Flutter governance assurance and baseline provenance."""
import importlib.util
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import unittest
import yaml

ROOT = Path(__file__).resolve().parents[2]
SPEC = importlib.util.spec_from_file_location(
    "flutter_governance", ROOT / "scripts/quality/check_governance_assurance.py"
)
gate = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(gate)


class FlutterGovernanceAssuranceTests(unittest.TestCase):
    def fixture_env(self, root, provider, event):
        for relative in (".github/workflows/quality.yml", ".gitcode/workflows/quality.yml"):
            (root / relative).parent.mkdir(parents=True)
            shutil.copyfile(ROOT / relative, root / relative)
        env = {k: v for k, v in os.environ.items() if k not in {
            "GITHUB_EVENT_NAME", "GITHUB_EVENT_PATH", "ATOMGIT_EVENT_NAME",
            "ATOMGIT_EVENT_PATH", "BASE_SHA", "HEAD_SHA",
        }}
        env[f"{provider}_EVENT_NAME"] = event
        env[f"{provider}_EVENT_PATH"] = str(root / "event.json")
        return env

    def git_fixture(self, before: str, after: str, filename: str = "test/example_test.dart"):
        tmp = tempfile.TemporaryDirectory()
        root = Path(tmp.name)
        subprocess.run(["git", "init", "-q", str(root)], check=True)
        subprocess.run(["git", "-C", str(root), "config", "user.name", "GOV Test"], check=True)
        subprocess.run(["git", "-C", str(root), "config", "user.email", "gov@example.invalid"], check=True)
        path = root / filename
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(before, encoding="utf-8")
        subprocess.run(["git", "-C", str(root), "add", "."], check=True)
        subprocess.run(["git", "-C", str(root), "commit", "-qm", "base"], check=True)
        base = subprocess.check_output(["git", "-C", str(root), "rev-parse", "HEAD"], text=True).strip()
        path.write_text(after, encoding="utf-8")
        subprocess.run(["git", "-C", str(root), "add", "."], check=True)
        subprocess.run(["git", "-C", str(root), "commit", "-qm", "change"], check=True)
        head = subprocess.check_output(["git", "-C", str(root), "rev-parse", "HEAD"], text=True).strip()
        return tmp, root, base, head

    def test_atomgit_merge_request_payload_normalizes_labels_body_and_shas(self):
        payload = {
            "event_type": "merge_request",
            "git_commit_no": "b" * 40,
            "git_target_branch_commit_no": "a" * 40,
            "labels": [{"name": "test-assurance-approved"}],
            "object_attributes": {
                "iid": 42,
                "description": "Test assurance rationale: reviewed replacement.",
            },
        }
        event = gate.normalize_pr_event(payload)
        self.assertEqual(("a" * 40, "b" * 40), gate.event_revisions(payload))
        self.assertEqual(
            [{"name": "test-assurance-approved"}],
            event["pull_request"]["labels"],
        )
        self.assertIn("Test assurance rationale:", event["pull_request"]["body"])

    def test_atomgit_context_pull_request_payload_is_supported(self):
        payload = {"pull_request": {
            "labels": [{"name": "ratchet-baseline-approved"}],
            "body": "Baseline change record: FLUTTER-BASELINE-001",
            "base": {"sha": "a" * 40},
            "head": {"sha": "b" * 40},
        }}
        self.assertEqual(("a" * 40, "b" * 40), gate.event_revisions(payload))
        self.assertIn(
            "ratchet-baseline-approved",
            {x["name"] for x in gate.normalize_pr_event(payload)["pull_request"]["labels"]},
        )

    def test_gitcode_workflow_requires_1200_2000_file_size_ratchet(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            workflow = root / ".gitcode/workflows/quality.yml"
            workflow.parent.mkdir(parents=True)
            workflow.write_text(
                "jobs:\n"
                "  analyzer-ratchet:\n    steps:\n      - run: bash analyze.sh\n"
                "  governance-assurance:\n    steps:\n"
                "      - run: python3 test_governance_assurance.py\n"
                "      - run: python3 check_governance_assurance.py\n"
                "      - run: echo $ATOMGIT_EVENT_PATH\n",
                encoding="utf-8",
            )
            errors = gate.gitcode_workflow_errors(root)
            self.assertTrue(any("file-size-ratchet" in item for item in errors), errors)

    def test_gitcode_workflow_requires_governance_assurance_job(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            workflow = root / ".gitcode/workflows/quality.yml"
            workflow.parent.mkdir(parents=True)
            workflow.write_text(
                "jobs:\n"
                "  analyzer-ratchet:\n    steps:\n      - run: bash ratchet.sh\n",
                encoding="utf-8",
            )
            errors = gate.gitcode_workflow_errors(root)
            self.assertTrue(any("governance-assurance" in item for item in errors), errors)

    def test_repository_quality_workflows_pass_the_self_audit(self):
        self.assertEqual([], gate.workflow_errors(ROOT))

    def test_atomgit_steps_handle_native_events_without_a_payload(self):
        workflow = yaml.safe_load((ROOT / ".gitcode/workflows/quality.yml").read_text(encoding="utf-8"))
        env = {k: v for k, v in os.environ.items() if k not in {
            "ATOMGIT_EVENT_PATH", "GITHUB_EVENT_NAME", "GITHUB_EVENT_PATH", "BASE_SHA", "HEAD_SHA",
        }}
        for job in ("file-size-ratchet", "governance-assurance"):
            command = workflow["jobs"][job]["steps"][-1]["run"]
            for name in ("Push", "Manual", "Scheduler", "MR", "unknown"):
                with self.subTest(job=job, event=name):
                    result = subprocess.run(["bash", "-c", command], cwd=ROOT,
                                            env=dict(env, ATOMGIT_EVENT_NAME=name),
                                            capture_output=True, text=True)
                    if name in {"MR", "unknown"}:
                        self.assertNotEqual(0, result.returncode)
                        self.assertIn("BLOCKED", result.stdout + result.stderr)
                    else:
                        self.assertEqual(0, result.returncode, result.stdout + result.stderr)
                        self.assertIn("non-PR event", result.stdout)

    def test_github_ci_rechecks_approval_changes_for_main_and_dev(self):
        workflow = yaml.safe_load((ROOT / ".github/workflows/ci.yml").read_text(encoding="utf-8"))
        triggers = workflow.get("on", workflow.get(True))
        self.assertEqual({"main", "dev"}, set(triggers["pull_request"]["branches"]))
        self.assertLessEqual({"opened", "synchronize", "reopened", "labeled", "unlabeled", "edited"},
                             set(triggers["pull_request"]["types"]))
        self.assertEqual("./.github/workflows/quality.yml", workflow["jobs"]["quality-gates"]["uses"])

    def test_github_label_and_pr_body_edits_recheck_assurance(self):
        tmp, root, base, head = self.git_fixture(
            "void main() { expect(true, isTrue); }\n", "void main() {}\n")
        with tmp:
            env = self.fixture_env(root, "GITHUB", "pull_request")
            path = Path(env["GITHUB_EVENT_PATH"])
            label = {"name": "test-assurance-approved"}
            rationale = "Test assurance rationale: reviewed."
            for action, labels, body, expected in (
                ("labeled", [label], rationale, "gate PASS"),
                ("unlabeled", [], rationale, "requires maintainer label"),
                ("edited", [label], "", "requires Test assurance rationale"),
                ("edited", [label], rationale, "gate PASS"),
            ):
                with self.subTest(action=action, expected=expected):
                    event = {"action": action, "pull_request": {
                        "base": {"sha": base}, "head": {"sha": head}, "labels": labels, "body": body}}
                    path.write_text(json.dumps(event), encoding="utf-8")
                    result = subprocess.run([sys.executable, str(SPEC.origin), "--repo-root", str(root)],
                                            env=env, capture_output=True, text=True)
                    self.assertEqual(int(expected != "gate PASS"), result.returncode, result.stdout)
                    self.assertIn(expected, result.stdout)

    def test_atomgit_trigger_subscription_and_checker_step_binding(self):
        relative = Path(".gitcode/workflows/quality.yml")
        source = (ROOT / relative).read_text(encoding="utf-8")
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            workflow = root / relative
            workflow.parent.mkdir(parents=True)
            doc = yaml.safe_load(source)
            trigger = doc.get("on", doc.get(True))["pull_request"]
            trigger["types"].remove("update")
            checker_step = doc["jobs"]["file-size-ratchet"]["steps"][-1]
            checker_step["env"].pop("ATOMGIT_EVENT_PATH")
            workflow.write_text(yaml.safe_dump(doc), encoding="utf-8")
            errors = gate.gitcode_workflow_errors(root)
            self.assertTrue(any("pull_request must subscribe" in item for item in errors), errors)
            self.assertIn("GitCode file-size-ratchet checker step missing ATOMGIT_EVENT_PATH binding", errors)
            checker_step["name"] = checker_step["run"]
            checker_step["run"] = "echo done"
            workflow.write_text(yaml.safe_dump(doc), encoding="utf-8")
            self.assertIn("GitCode file-size-ratchet does not invoke its authoritative checker",
                          gate.gitcode_workflow_errors(root))

    def test_gitcode_size_step_checks_both_payload_shapes_at_the_line_limits(self):
        workflow = yaml.safe_load((ROOT / ".gitcode/workflows/quality.yml").read_text(encoding="utf-8"))
        command = workflow["jobs"]["file-size-ratchet"]["steps"][-1]["run"]
        cases = [
            ("pull_request", "lib/example.dart", 1200),
            ("MR", "test/example_test.dart", 2000),
        ]
        for event_name, path, limit in cases:
            for count in (limit, limit + 1):
                with self.subTest(event_name=event_name, count=count):
                    tmp, root, base, head = self.git_fixture("// old\n", "// new\n" * count, path)
                    with tmp:
                        script = Path("scripts/quality/check_file_size_ratchet.sh")
                        (root / script).parent.mkdir(parents=True)
                        shutil.copyfile(ROOT / script, root / script)
                        payload = ({"pull_request": {"base": {"sha": base}, "head": {"sha": head}}}
                                   if event_name == "pull_request" else {
                                       "object_attributes": {}, "git_target_branch_commit_no": base,
                                       "git_commit_no": head})
                        event_path = root / "event.json"
                        event_path.write_text(json.dumps(payload), encoding="utf-8")
                        env = dict(os.environ, ATOMGIT_EVENT_NAME=event_name, ATOMGIT_EVENT_PATH=str(event_path))
                        result = subprocess.run(["bash", "-c", command], cwd=root, env=env,
                                                capture_output=True, text=True)
                        self.assertEqual(int(count > limit), result.returncode, result.stdout + result.stderr)
                        self.assertIn("changed Dart files checked=1", result.stdout)

    def test_atomgit_unknown_event_and_symbolic_revision_are_blocked(self):
        tmp, root, base, head = self.git_fixture("// before\n", "// after\n")
        with tmp:
            event = {"pull_request": {"base": {"sha": base}, "head": {"sha": head}, "labels": [], "body": ""}}
            env = self.fixture_env(root, "ATOMGIT", "MR")
            path = Path(env["ATOMGIT_EVENT_PATH"])
            for name, revision, expected in (("MR", head, "gate PASS"), ("MR", "HEAD", "immutable"),
                                             ("unknown", head, "unrecognized")):
                with self.subTest(name=name, revision=revision):
                    event["pull_request"]["head"]["sha"] = revision
                    path.write_text(json.dumps(event), encoding="utf-8")
                    env["ATOMGIT_EVENT_NAME"] = name
                    result = subprocess.run([sys.executable, str(SPEC.origin), "--repo-root", str(root)],
                                            env=env, capture_output=True, text=True)
                    self.assertEqual(0 if expected == "gate PASS" else 1, result.returncode, result.stdout)
                    self.assertIn(expected, result.stdout)

    def test_atomgit_label_events_recheck_the_current_approval(self):
        tmp, root, base, head = self.git_fixture(
            "void main() { expect(true, isTrue); }\n", "void main() {}\n")
        with tmp:
            payload = {"object_attributes": {"description": "Test assurance rationale: reviewed."},
                       "git_target_branch_commit_no": base, "git_commit_no": head}
            env = self.fixture_env(root, "ATOMGIT", "MR")
            path = Path(env["ATOMGIT_EVENT_PATH"])
            for action in ("open", "update", "reopen", "labeled", "unlabeled"):
                with self.subTest(action=action):
                    payload["action"] = action
                    approved = action == "labeled"
                    payload["labels"] = [{"title": "test-assurance-approved"}] if approved else []
                    path.write_text(json.dumps(payload), encoding="utf-8")
                    result = subprocess.run([sys.executable, str(SPEC.origin), "--repo-root", str(root)],
                                            env=env, capture_output=True, text=True)
                    self.assertEqual(0 if approved else 1, result.returncode, result.stdout + result.stderr)
                    self.assertIn("gate PASS" if approved else "requires maintainer label", result.stdout)

    def test_dart_expect_and_expect_later_removals_are_detected(self):
        for assertion in (
            "    expect(actual, expected);\n",
            "    await expectLater(future, completes);\n",
            "    assert(value == expected);\n",
            "    verify(() => mock.call()).called(1);\n",
            "    verifyNever(() => mock.call());\n",
            "    fail('unexpected');\n",
            "    testWidgets('case', (tester) async {}, skip: true);\n",
        ):
            with self.subTest(assertion=assertion):
                tmp, root, base, head = self.git_fixture(
                    "void testCase() {\n" + assertion + "}\n",
                    "void testCase() {}\n",
                )
                try:
                    changes = [("M", "test/example_test.dart")]
                    self.assertTrue(gate.removed_test_assurance(root, base, head, changes))
                finally:
                    tmp.cleanup()

    def test_deleted_and_renamed_test_paths_are_classified(self):
        self.assertTrue(gate.is_test("test/widget_test.dart"))
        self.assertTrue(gate.is_test("integration_test/login_test.dart"))
        self.assertTrue(gate.is_test("test/unit_test.py"))

    def test_test_assurance_requires_label_and_rationale(self):
        changes = [("M", "test/widget_test.dart")]
        errors = gate.validate(Path("."), changes, {"pull_request": {}}, "a", "b", True)
        self.assertTrue(any("test-assurance-approved" in error for error in errors), errors)
        self.assertTrue(any("Test assurance rationale" in error for error in errors), errors)

    def test_approved_test_assurance_change_passes(self):
        event = {"pull_request": {
            "labels": [{"name": "test-assurance-approved"}],
            "body": "Test assurance rationale: replaced with an equivalent stronger property test.",
        }}
        self.assertEqual([], gate.validate(
            Path("."), [("M", "test/widget_test.dart")], event, "a", "b", True
        ))

    def test_coverage_configuration_changes_require_assurance(self):
        for path in (
            "coverage/lcov.info",
            ".coveragerc",
            ".nycrc",
            "codecov.yml",
            "tool/vitest.config.ts",
        ):
            with self.subTest(path=path):
                self.assertTrue(gate.is_coverage_config(path))
                errors = gate.validate(
                    Path("."), [("M", path)], {"pull_request": {}}, "a", "b", False
                )
                self.assertTrue(any("test-assurance-approved" in error for error in errors), errors)
                self.assertTrue(any("Test assurance rationale" in error for error in errors), errors)

    def test_flutter_ratchet_baseline_paths_are_protected(self):
        for path in (
            "scripts/quality/analyzer_ratchet_baseline.txt",
            "scripts/quality/i18n_hardcoded_baseline.txt",
            "scripts/quality/riverpod_lifecycle_baseline.txt",
            "scripts/quality/analyze_baseline.txt",
            "scripts/quality/file_size_baseline.txt",
        ):
            with self.subTest(path=path):
                self.assertTrue(gate.is_baseline(path))

    def test_ledger_cannot_be_changed_without_baseline_file(self):
        errors = gate.validate(
            Path("."), [("M", gate.LEDGER)], {"pull_request": {}}, "a", "b", False
        )
        self.assertTrue(any("ledger cannot change without" in error for error in errors), errors)

    def write_ledger(self, root: Path, base: str, head: str, path: str):
        before = gate.blob_sha(root, base, path)
        after = gate.blob_sha(root, head, path)
        ledger = root / gate.LEDGER
        ledger.parent.mkdir(parents=True, exist_ok=True)
        ledger.write_text(yaml.safe_dump({
            "schema_version": 2,
            "records": [{
                "id": "FLUTTER-BASELINE-001",
                "files": [path],
                "reason": "verified baseline update",
                "linked_issue": "#1",
                "owner": "flutter",
                "reviewer": "maintainer",
                "before_commit_sha": base,
                "before_blob_shas": {path: before},
                "after_blob_shas": {path: after},
                "generated_by": "pinned analyzer toolchain",
                "summary": "updated only the declared baseline",
            }],
        }), encoding="utf-8")

    def test_baseline_record_validates_exact_blob_provenance(self):
        path = "scripts/quality/analyzer_ratchet_baseline.txt"
        tmp, root, base, head = self.git_fixture("old\n", "new\n", path)
        try:
            self.write_ledger(root, base, head, path)
            errors = gate.validate_baseline_record(
                root, {path}, "Baseline change record: FLUTTER-BASELINE-001", base, head
            )
            self.assertEqual([], errors)
        finally:
            tmp.cleanup()

    def test_baseline_record_rejects_wrong_blob_sha(self):
        path = "scripts/quality/analyzer_ratchet_baseline.txt"
        tmp, root, base, head = self.git_fixture("old\n", "new\n", path)
        try:
            self.write_ledger(root, base, head, path)
            ledger = root / gate.LEDGER
            data = yaml.safe_load(ledger.read_text(encoding="utf-8"))
            data["records"][0]["after_blob_shas"][path] = "a" * 40
            ledger.write_text(yaml.safe_dump(data), encoding="utf-8")
            errors = gate.validate_baseline_record(
                root, {path}, "Baseline change record: FLUTTER-BASELINE-001", base, head
            )
            self.assertTrue(any("does not match" in error for error in errors), errors)
        finally:
            tmp.cleanup()

    def test_baseline_record_must_exactly_cover_changed_paths(self):
        path = "scripts/quality/analyzer_ratchet_baseline.txt"
        tmp, root, base, head = self.git_fixture("old\n", "new\n", path)
        try:
            self.write_ledger(root, base, head, path)
            errors = gate.validate_baseline_record(
                root, {path, "scripts/quality/i18n_hardcoded_baseline.txt"},
                "Baseline change record: FLUTTER-BASELINE-001", base, head
            )
            self.assertTrue(any("exactly match changed baselines" in error for error in errors), errors)
        finally:
            tmp.cleanup()

    def test_missing_pr_context_is_not_accepted(self):
        self.assertTrue(gate.validate(
            Path("."), [], {}, "a", "b", False
        ))


    def test_quality_workflow_requires_all_mandatory_jobs(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            workflow = root / ".github/workflows/quality.yml"
            workflow.parent.mkdir(parents=True)
            workflow.write_text("jobs:\n  flutter-analyze:\n    steps:\n      - run: echo ok\n", encoding="utf-8")
            errors = gate.workflow_errors(root)
            self.assertTrue(any("mandatory quality job missing" in item for item in errors), errors)

    def test_quality_workflow_allows_failure_artifact_collection_with_explicit_failure(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            workflow = root / ".github/workflows/quality.yml"
            workflow.parent.mkdir(parents=True)
            workflow.write_text(
                "jobs:\n"
                "  auto-test-framework:\n    steps:\n      - run: echo ok\n"
                "  sqlite-migration-gate:\n    steps:\n      - run: echo ok\n"
                "  flutter-analyze:\n    steps:\n      - run: |\n          formatter || true\n          echo artifact\n          exit 1\n"
                "  secrets-scan:\n    steps:\n      - run: echo ok\n"
                "  governance-assurance:\n    steps:\n      - run: python3 check_governance_assurance.py\n",
                encoding="utf-8",
            )
            errors = gate.workflow_errors(root)
            self.assertFalse(any("shell success fallback" in item for item in errors), errors)

    def test_quality_workflow_rejects_bypasses_in_mandatory_jobs(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            workflow = root / ".github/workflows/quality.yml"
            workflow.parent.mkdir(parents=True)
            workflow.write_text(
                "jobs:\n"
                "  auto-test-framework:\n    steps:\n      - run: echo ok || true\n"
                "  sqlite-migration-gate:\n    steps:\n      - run: echo ok\n"
                "  flutter-analyze:\n    continue-on-error: true\n    steps:\n      - run: echo ok\n"
                "  secrets-scan:\n    steps:\n      - run: echo ok\n"
                "  governance-assurance:\n    steps:\n      - run: python3 check_governance_assurance.py\n",
                encoding="utf-8",
            )
            errors = gate.workflow_errors(root)
            self.assertTrue(any("shell success fallback" in item for item in errors), errors)
            self.assertTrue(any("job-level continue-on-error" in item for item in errors), errors)

if __name__ == "__main__":
    unittest.main(verbosity=2)
