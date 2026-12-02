"""Synthetic filesystem fixtures for F14 evidence admission, never device tests.

The APKs and logs are arbitrary bytes marked synthetic. Passing these tests
proves the integrity/scope gate, not any Android hardware behavior.
"""

import copy
from datetime import datetime, timedelta, timezone
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

import yaml

ROOT = Path(__file__).resolve().parents[3]
SCRIPTS = ROOT / "scripts"
BUILDAPP_TOOLS = SCRIPTS / "build" / "buildapp"
sys.path.insert(0, str(BUILDAPP_TOOLS))
sys.path.insert(0, str(Path(__file__).resolve().parent))
sys.path.insert(0, str(Path(__file__).resolve().parent))
import device_evidence as evidence  # noqa: E402


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def set_field(document, path, value):
    current = document
    for key in path[:-1]:
        current = current[key]
    current[path[-1]] = value


class DeviceEvidenceTests(unittest.TestCase):
    def setUp(self):
        temporary = tempfile.TemporaryDirectory(prefix="synthetic-buildapp-evidence-")
        self.addCleanup(temporary.cleanup)
        self.root = Path(temporary.name)
        self.origin = self.make_receipt("original")
        self.candidate = self.make_receipt("candidate")
        bundle = self.root / "synthetic-device-record"
        bundle.mkdir()
        self.record_path = bundle / "evidence.json"
        (bundle / "vendor.apk").write_bytes(b"synthetic vendor APK, not installable")
        (bundle / "device.log").write_bytes(b"synthetic reviewed log, no device was tested")
        origin = yaml.safe_load(self.origin.read_text())
        self.record = {
            "schema_version": 1,
            "test_id": "F14.android.dual-app-coexistence",
            "result": "PASS",
            "subject": {
                "run_id": origin["run_id"], "manifest_sha256": sha(self.origin),
                "checksums_sha256": sha(self.origin.parent / "SHA256SUMS"),
                "source_commit": origin["source_commit"], "customer_id": "synthetic-alpha",
                "environment": "development", "platform": "android",
                "application_id": "com.example.synthetic.alpha", "url_scheme": "syntheticalpha",
                "artifact_sha256": sha(self.origin.parent / "android/app-release.apk"),
            },
            "tested_at_utc": "2000-01-02T00:00:00Z", "tested_by": "synthetic-operator",
            "device": {"kind": "physical", "id": "synthetic-device", "model": "synthetic-model",
                       "os": "synthetic Android", "api_level": 35},
            "vendor": {"application_id": "pub.imboy.app", "version": "synthetic",
                       "url_scheme": "imboy", "artifact": {"path": "vendor.apk", "sha256": sha(bundle / "vendor.apk")}},
            "checks": {"customer_scheme_unique": "PASS", "vendor_scheme_not_claimed": "PASS",
                       "dual_process_coexistence": "PASS"},
            "logs": [{"path": "device.log", "sha256": sha(bundle / "device.log")}],
        }
        self.save_record()

    def make_receipt(self, name, changes=(), apk=b"synthetic customer APK, not installable"):
        path = self.root / name / "build-manifest.yaml"
        path.parent.mkdir()
        document = {
            "receipt_version": 2, "run_id": "synthetic-" + name,
            "source_commit": "a" * 40, "customer_id": "synthetic-alpha",
            "environment": "development", "platforms": "android", "mode": "real-build",
            "build_status": "PASS", "generated_at_utc": "2000-01-01T00:00:00Z",
            "identity_used": {"android_application_id": "com.example.synthetic.alpha"},
            "url_scheme": {"configured_url_scheme": "syntheticalpha", "vendor_scheme_inherited": False,
                           "url_scheme_validation_status": "verified",
                           "device_coexistence_test_status": "DEVICE_TEST_PENDING",
                           "device_coexistence_evidence_source": "not-run"},
            "artifact_checks": {"android_apk_url_schemes": "syntheticalpha, https",
                                "android_apk_check_tool": "apkanalyzer manifest print"},
            "artifacts": ["android/app-release.apk"],
        }
        for field, value in changes:
            set_field(document, field, value)
        for artifact in document["artifacts"]:
            output = path.parent / artifact
            output.parent.mkdir(parents=True, exist_ok=True)
            output.write_bytes(apk if artifact == "android/app-release.apk" else b"synthetic other artifact")
        (path.parent / "build.log").write_text("synthetic build log; no compiler was run\n")
        path.write_text(yaml.safe_dump(document), encoding="utf-8")
        self.seal(path)
        return path

    def seal(self, path):
        document = yaml.safe_load(path.read_text())
        files = ["build-manifest.yaml", "build.log", *document["artifacts"]]
        (path.parent / "SHA256SUMS").write_text(
            "".join(f"{sha(path.parent / name)}  {name}\n" for name in files), encoding="utf-8")

    def save_record(self, record=None):
        self.record_path.write_text(json.dumps(self.record if record is None else record), encoding="utf-8")

    def assess(self, candidate=None, origin=None):
        return evidence.assess(origin or self.origin, candidate or self.candidate,
                               self.record_path, "synthetic-reviewer")

    def assert_pending(self, result, reason):
        self.assertEqual(result["status"], "DEVICE_TEST_PENDING", result)
        self.assertIn(reason, result["reason"])
        self.assertNotIn("verified_scope", result)

    def test_direct_evidence_binds_the_exact_sealed_receipt(self):
        before = {path: sha(path) for path in (self.origin, self.origin.parent / "SHA256SUMS")}
        result = self.assess(candidate=self.origin)
        self.assertEqual(result["status"], "DEVICE_TEST_VERIFIED")
        self.assertEqual(result["origin"]["subject"], self.record["subject"])
        self.assertEqual(result["origin"], result["candidate"])
        self.assertEqual(result["evidence_sha256"], sha(self.record_path))
        self.assertEqual(before, {path: sha(path) for path in before})

    def test_actual_shell_writer_receipt_is_compatible_with_evidence_admission(self):
        # Run only the production serializer, then seal synthetic APK/log bytes.
        # No Flutter build, adb invocation or physical device test occurs.
        import test_manifest as writer_tests

        receipt = writer_tests.ReceiptWriterTests().render(
            platforms=("android",), inventory=("android/app-release.apk",),
            CUSTOMER_ID="synthetic-alpha", APP_ID="com.example.synthetic.alpha",
            DRY_RUN="0", BUILD_STATUS="PASS", RESOLVED_SCHEME="syntheticalpha",
            ANDROID_REGISTERED_SCHEMES="syntheticalpha, https",
            ANDROID_APK_SCHEMES="syntheticalpha, https",
            ANDROID_APK_TOOL="apkanalyzer manifest print")
        target = self.make_receipt("actual-writer")
        target.write_text(yaml.safe_dump(receipt), encoding="utf-8")
        self.seal(target)
        record = copy.deepcopy(self.record)
        record["subject"].update(run_id=receipt["run_id"], source_commit=receipt["source_commit"],
                                 manifest_sha256=sha(target),
                                 checksums_sha256=sha(target.parent / "SHA256SUMS"))
        record["tested_at_utc"] = datetime.now(timezone.utc).isoformat().replace("+00:00", "Z")
        self.save_record(record)
        self.assertEqual(self.assess(origin=target, candidate=target)["status"], "DEVICE_TEST_VERIFIED")

    def test_identical_apk_can_be_inherited_with_a_different_run_and_source_commit(self):
        target = self.make_receipt("new-source", [(('source_commit',), "b" * 40)])
        result = self.assess(candidate=target)
        self.assertEqual(result["status"], "DEVICE_TEST_INHERITED")
        self.assertNotEqual(result["origin"]["subject"]["manifest_sha256"],
                            result["candidate"]["subject"]["manifest_sha256"])
        self.assertEqual(result["verified_scope"]["device"], self.record["device"])
        self.assertEqual(result["verified_scope"]["vendor"], self.record["vendor"])
        self.assertEqual(result["attestation"]["logs"], self.record["logs"])
        self.assertEqual(result["candidate"]["subject"]["source_commit"], "b" * 40)

    def test_customer_environment_and_native_identity_changes_block_inheritance(self):
        cases = [
            ([(('customer_id',), "synthetic-beta")], "customer_id"),
            ([(('environment',), "production")], "environment"),
            ([(('identity_used', 'android_application_id'), "com.example.synthetic.beta")], "application_id"),
            ([(('url_scheme', 'configured_url_scheme'), "syntheticbeta"),
              (('artifact_checks', 'android_apk_url_schemes'), "syntheticbeta, https")], "url_scheme"),
        ]
        for index, (changes, reason) in enumerate(cases):
            with self.subTest(reason=reason):
                target = self.make_receipt(f"identity-{index}", changes)
                self.assert_pending(self.assess(candidate=target), f"scope mismatch: {reason}")

    def test_changed_apk_blocks_inheritance_even_with_the_same_source(self):
        target = self.make_receipt("new-apk", apk=b"different synthetic customer APK")
        self.assert_pending(self.assess(candidate=target), "scope mismatch: artifact_sha256")

    def test_platform_dry_run_and_failed_builds_cannot_borrow_android_evidence(self):
        cases = [(("platforms",), "ios"), (("platforms",), "web"),
                 (("mode",), "dry-run"), (("build_status",), "DRY_RUN"), (("build_status",), "FAIL")]
        for index, (field, value) in enumerate(cases):
            with self.subTest(field=field, value=value):
                target = self.make_receipt(f"unsupported-{index}", [(field, value)])
                reason = "Android evidence" if field == ("platforms",) else "successful real build"
                self.assert_pending(self.assess(candidate=target), reason)

    def test_mixed_receipt_only_receives_android_scope(self):
        target = self.make_receipt("mixed", [(("platforms",), "android ios web"),
                                  (("artifacts",), ["android/app-release.apk", "ios/unsigned.zip", "web/index.html"])])
        result = self.assess(candidate=target)
        self.assertEqual(result["status"], "DEVICE_TEST_INHERITED")
        self.assertEqual(result["verified_scope"]["platform"], "android")
        self.assertNotIn("ios", result["verified_scope"])
        self.assertNotIn("web", result["verified_scope"])

    def test_each_candidate_still_needs_its_own_private_scheme_and_f12_f13_checks(self):
        cases = [(("url_scheme", "vendor_scheme_inherited"), True, "vendor scheme"),
                 (("url_scheme", "configured_url_scheme"), "imboy", "vendor scheme"),
                 (("url_scheme", "url_scheme_validation_status"), "not-applicable", "F12/F13"),
                 (("artifact_checks", "android_apk_url_schemes"), "syntheticalpha, imboy", "F12/F13"),
                 (("artifact_checks", "android_apk_url_schemes"), "https", "F12/F13"),
                 (("artifact_checks", "android_apk_check_tool"), "none", "F12/F13")]
        for index, (field, value, reason) in enumerate(cases):
            with self.subTest(field=field, value=value):
                target = self.make_receipt(f"unchecked-{index}", [(field, value)])
                self.assert_pending(self.assess(candidate=target), reason)

    def test_legacy_verified_status_and_an_inherited_decision_are_not_raw_evidence(self):
        legacy = self.make_receipt("legacy", [(("url_scheme", "device_coexistence_test_status"), "DEVICE_TEST_VERIFIED")])
        self.record_path.unlink()
        self.assert_pending(self.assess(candidate=legacy), "required file is missing")
        self.save_record()
        decision = self.assess()
        self.assertEqual(decision["status"], "DEVICE_TEST_INHERITED")
        self.save_record(decision)
        self.assert_pending(self.assess(), "original device test did not pass")

    def test_incomplete_or_mismatched_attestations_fail_closed(self):
        future = (datetime.now(timezone.utc) + timedelta(days=1)).isoformat().replace("+00:00", "Z")
        cases = [(("schema_version",), True, "schema/test"), (("schema_version",), 2, "schema/test"),
                 (("test_id",), "F14.ios", "schema/test"), (("result",), "FAIL", "did not pass"),
                 (("subject", "manifest_sha256"), "0" * 64, "bind the original"),
                 (("subject", "run_id"), "another-run", "bind the original"),
                 (("subject", "artifact_sha256"), "0" * 64, "bind the original"),
                 (("tested_at_utc",), "1999-01-01T00:00:00Z", "follow the original build"),
                 (("tested_at_utc",), future, "cannot be in the future"),
                 (("tested_at_utc",), "2000-01-02T00:00:00+08:00", "UTC"),
                 (("tested_at_utc",), "not-a-dateZ", "invalid tested_at_utc"),
                 (("tested_by",), "", "nonempty")]
        for field, value, reason in cases:
            with self.subTest(field=field, value=value):
                record = copy.deepcopy(self.record)
                set_field(record, field, value)
                self.save_record(record)
                self.assert_pending(self.assess(), reason)

    def test_physical_device_identity_and_os_are_required(self):
        for field, value in (("kind", "emulator"), ("id", ""), ("model", ""), ("os", ""),
                             ("api_level", 0), ("api_level", True), ("api_level", "35")):
            with self.subTest(field=field, value=value):
                record = copy.deepcopy(self.record)
                record["device"][field] = value
                self.save_record(record)
                self.assert_pending(self.assess(), "device")

    def test_all_three_checks_must_explicitly_pass(self):
        for check in self.record["checks"]:
            for value in ("FAIL", "SKIP", True, None):
                with self.subTest(check=check, value=value):
                    record = copy.deepcopy(self.record)
                    record["checks"][check] = value
                    self.save_record(record)
                    self.assert_pending(self.assess(), "all three F14")

    def test_vendor_identity_and_attachment_are_required(self):
        cases = [(("application_id",), "com.example.synthetic.alpha", "separate app"),
                 (("version",), "", "nonempty"), (("url_scheme",), "another", "separate app"),
                 (("artifact", "sha256"), "0" * 64, "vendor APK hash mismatch"),
                 (("artifact", "path"), "missing.apk", "required file is missing")]
        for field, value, reason in cases:
            with self.subTest(field=field, value=value):
                record = copy.deepcopy(self.record)
                set_field(record["vendor"], field, value)
                self.save_record(record)
                self.assert_pending(self.assess(), reason)

    def test_raw_logs_cannot_be_missing_changed_empty_or_duplicated(self):
        cases = [([], "raw device logs"),
                 ([{"path": "missing.log", "sha256": "0" * 64}], "required file is missing"),
                 ([{"path": "device.log", "sha256": "0" * 64}], "raw device log hash mismatch"),
                 (self.record["logs"] * 2, "duplicate raw device log")]
        for logs, reason in cases:
            with self.subTest(reason=reason):
                record = copy.deepcopy(self.record)
                record["logs"] = logs
                self.save_record(record)
                self.assert_pending(self.assess(), reason)
        self.save_record()
        (self.record_path.parent / "device.log").write_bytes(b"")
        self.assert_pending(self.assess(), "must not be empty")

    def test_the_customer_apk_cannot_also_be_the_second_coexisting_app(self):
        vendor = self.record_path.parent / "vendor.apk"
        vendor.write_bytes((self.origin.parent / "android/app-release.apk").read_bytes())
        self.record["vendor"]["artifact"]["sha256"] = sha(vendor)
        self.save_record()
        self.assert_pending(self.assess(), "vendor and customer APKs must be distinct")

    def test_unsafe_attachment_paths_and_symlinks_are_rejected(self):
        for name in ("../device.log", "/tmp/device.log", "./device.log", "dir\\device.log"):
            with self.subTest(path=name):
                record = copy.deepcopy(self.record)
                record["logs"][0]["path"] = name
                self.save_record(record)
                self.assert_pending(self.assess(), "unsafe relative file path")
        self.save_record()
        log = self.record_path.parent / "device.log"
        log.rename(self.root / "outside.log")
        log.symlink_to(self.root / "outside.log")
        self.assert_pending(self.assess(), "symlink")

    def test_receipt_checksum_missing_duplicate_extra_and_mismatched_entries_are_rejected(self):
        sums = self.candidate.parent / "SHA256SUMS"
        original = sums.read_text()
        cases = [("".join(original.splitlines(keepends=True)[1:]), "cover exactly"),
                 (original + original.splitlines(keepends=True)[0], "duplicate SHA256SUMS"),
                 (original + "0" * 64 + "  unlisted.file\n", "cover exactly"),
                 ("0" * 64 + original[64:], "receipt hash mismatch"),
                 ("invalid-checksum\n", "invalid SHA256SUMS")]
        for contents, reason in cases:
            with self.subTest(reason=reason):
                sums.write_text(contents)
                self.assert_pending(self.assess(), reason)
        sums.unlink()
        self.assert_pending(self.assess(), "required file is missing")

    def test_checksum_paths_cannot_escape_or_traverse_symlinked_directories(self):
        target = self.candidate
        document = yaml.safe_load(target.read_text())
        outside = self.root / "escape.apk"
        outside.write_bytes(b"synthetic outside file")
        document["artifacts"].append("../escape.apk")
        target.write_text(yaml.safe_dump(document))
        self.seal(target)
        self.assert_pending(self.assess(), "unsafe relative file path")
        document["artifacts"].remove("../escape.apk")
        target.write_text(yaml.safe_dump(document))
        self.seal(target)
        android = target.parent / "android"
        android.rename(self.root / "outside-android")
        android.symlink_to(self.root / "outside-android", target_is_directory=True)
        self.assert_pending(self.assess(), "symlink")

    def test_duplicate_json_and_yaml_keys_are_rejected(self):
        text = self.record_path.read_text()
        self.record_path.write_text(text.replace('"schema_version": 1', '"schema_version": 1, "schema_version": 1'))
        self.assert_pending(self.assess(), "duplicate evidence/receipt field")
        self.save_record()
        self.candidate.write_text(self.candidate.read_text() + "run_id: duplicate\n")
        self.assert_pending(self.assess(), "duplicate evidence/receipt field")

    def test_same_run_with_changed_sealed_manifest_is_not_inheritance(self):
        target = self.make_receipt("same-run", [(("run_id",), "synthetic-original"),
                                               (("source_commit",), "b" * 40)])
        self.assert_pending(self.assess(candidate=target), "same run_id has different sealed receipt")

    def test_same_run_cannot_change_its_log_or_other_declared_artifacts(self):
        for index, name in enumerate(("build.log", "web/index.html")):
            with self.subTest(changed_file=name):
                changes = [(("platforms",), "android web"),
                           (("artifacts",), ["android/app-release.apk", "web/index.html"])]
                original = self.make_receipt(f"sealed-origin-{index}", changes)
                target = self.make_receipt(f"sealed-target-{index}", changes)
                target.write_bytes(original.read_bytes())
                self.seal(target)
                self.assertEqual(sha(original), sha(target))
                self.assertEqual(sha(original.parent / "SHA256SUMS"), sha(target.parent / "SHA256SUMS"))
                record = copy.deepcopy(self.record)
                record["subject"].update(run_id=f"synthetic-sealed-origin-{index}",
                                         manifest_sha256=sha(original),
                                         checksums_sha256=sha(original.parent / "SHA256SUMS"))
                self.save_record(record)
                (target.parent / name).write_bytes(b"changed synthetic sealed input")
                self.seal(target)
                self.assert_pending(self.assess(origin=original, candidate=target),
                                    "same run_id has different sealed receipt")

    def test_old_evidence_does_not_authorize_a_resealed_original_log(self):
        (self.origin.parent / "build.log").write_bytes(b"changed synthetic original build log")
        self.seal(self.origin)
        self.assert_pending(self.assess(), "bind the original")

    def test_decision_publication_is_immutable_and_outside_receipts(self):
        result = self.assess()
        output = self.root / "acceptance" / "decision.json"
        evidence.publish_decision(output, result, (self.origin, self.candidate))
        before = output.read_bytes()
        with self.assertRaises(FileExistsError):
            evidence.publish_decision(output, {**result, "status": "changed"}, (self.origin, self.candidate))
        self.assertEqual(output.read_bytes(), before)
        self.assertEqual(list(output.parent.glob(".device-evidence-*")), [])
        alias = self.root / "receipt-alias"
        alias.symlink_to(self.candidate.parent, target_is_directory=True)
        for forbidden in (self.origin.parent / "decision.json", self.candidate, alias / "decision.json"):
            with self.subTest(output=forbidden), self.assertRaisesRegex(evidence.EvidenceError, "outside sealed receipt"):
                evidence.publish_decision(forbidden, result, (self.origin, self.candidate))

    def test_cli_publishes_readable_pending_decision_with_failure_exit(self):
        self.record["checks"]["dual_process_coexistence"] = "FAIL"
        self.save_record()
        output = self.root / "cli-acceptance" / "pending.json"
        command = [sys.executable, str(BUILDAPP_TOOLS / "device_evidence.py"),
                   "--origin", str(self.origin), "--candidate", str(self.candidate),
                   "--evidence", str(self.record_path), "--reviewer", "synthetic-reviewer",
                   "--output", str(output)]
        process = subprocess.run(command, capture_output=True, text=True)
        self.assertEqual(process.returncode, 1, process.stderr)
        self.assert_pending(json.loads(output.read_text()), "all three F14")
        self.assertIn("DEVICE_TEST_PENDING", process.stdout)
        before = output.read_bytes()
        repeated = subprocess.run(command, capture_output=True, text=True)
        self.assertEqual(repeated.returncode, 2)
        self.assertEqual(output.read_bytes(), before)


if __name__ == "__main__":
    unittest.main()
