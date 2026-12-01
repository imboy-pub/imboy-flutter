#!/usr/bin/env python3
"""Assess submitted Android F14 evidence without rewriting build receipts.

This validates integrity and scope of a reviewed attestation; it does not run
adb or authenticate the operator's claims. Only identical APK bytes and the
same customer/environment/native identity permit reuse. PyYAML is supplied by
the repository's hash-pinned tooling requirements, not the build runtime.
"""

import argparse
from datetime import datetime, timezone
import hashlib
import json
import os
from pathlib import Path
import re
import sys
import tempfile

import yaml


TEST_ID = "F14.android.dual-app-coexistence"
POLICY = "exact-artifact-and-identity-v1"
PENDING = "DEVICE_TEST_PENDING"
APK = "android/app-release.apk"
CHECKS = ("customer_scheme_unique", "vendor_scheme_not_claimed", "dual_process_coexistence")


class EvidenceError(ValueError):
    """A missing or mismatched prerequisite must never become a pass."""


def require(condition, message):
    if not condition:
        raise EvidenceError(message)


def mapping(value, name):
    require(isinstance(value, dict), f"{name} must be a mapping")
    return value


def nonempty(value, name):
    require(isinstance(value, str) and bool(value.strip()), f"{name} must be a nonempty string")
    return value


def digest(path):
    result = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            result.update(chunk)
    return result.hexdigest()


def unique_mapping(pairs):
    result = {}
    for key, value in pairs:
        require(key not in result, "duplicate evidence/receipt field")
        result[key] = value
    return result


class ReceiptLoader(yaml.SafeLoader):
    pass


def yaml_mapping(loader, node):
    # Reject YAML merges as well as duplicate keys; the writer uses neither.
    return unique_mapping(loader.construct_pairs(node, deep=True))


ReceiptLoader.add_constructor(yaml.resolver.BaseResolver.DEFAULT_MAPPING_TAG, yaml_mapping)


def relative_file(root, name):
    nonempty(name, "file path")
    parts = name.split("/")
    require(not any(part in ("", ".", "..") for part in parts)
            and not any(char in name for char in "\\\r\n\0"), "unsafe relative file path")
    path = root
    for part in parts:
        path = path / part
        require(not path.is_symlink(), "symlink evidence/receipt files are not allowed")
    require(path.is_file(), f"required file is missing: {name}")
    return path


def utc_time(value, name):
    if isinstance(value, datetime):
        result = value
    else:
        nonempty(value, name)
        require(value.endswith("Z"), f"{name} must use UTC with a Z suffix")
        try:
            result = datetime.fromisoformat(value[:-1] + "+00:00")
        except ValueError as exc:
            raise EvidenceError(f"invalid {name}") from exc
    require(result.tzinfo is not None and result.utcoffset().total_seconds() == 0,
            f"{name} must use UTC")
    return result


def read_receipt(filename):
    path = Path(filename).absolute()
    require(path.name == "build-manifest.yaml", "expected build-manifest.yaml")
    root = path.parent.resolve()
    path = relative_file(root, path.name)
    manifest_bytes = path.read_bytes()
    receipt = mapping(yaml.load(manifest_bytes, Loader=ReceiptLoader), "receipt")
    require(type(receipt.get("receipt_version")) is int and receipt["receipt_version"] == 2,
            "unsupported build receipt version")
    require(receipt.get("build_status") == "PASS" and receipt.get("mode") == "real-build",
            "device evidence requires a successful real build, never a dry-run")
    platforms = nonempty(receipt.get("platforms"), "platforms").split()
    require("android" in platforms and set(platforms) <= {"android", "ios", "web"},
            "Android evidence cannot verify iOS or Web receipts")
    artifacts = receipt.get("artifacts")
    require(isinstance(artifacts, list) and all(isinstance(item, str) for item in artifacts),
            "artifacts must be a list of paths")
    require(len(artifacts) == len(set(artifacts)) and APK in artifacts,
            "receipt must list its Android APK exactly once")
    require(not {"build-manifest.yaml", "build.log", "SHA256SUMS"}.intersection(artifacts),
            "receipt metadata cannot be listed as build artifacts")
    checksums_path = relative_file(root, "SHA256SUMS")
    checksums_bytes = checksums_path.read_bytes()
    sums = {}
    for line in checksums_bytes.decode("utf-8").splitlines():
        match = re.fullmatch(r"([0-9a-f]{64}) [ *](.+)", line)
        require(match is not None, "invalid SHA256SUMS entry")
        sha, name = match.groups()
        require(name not in sums, "duplicate SHA256SUMS entry")
        sums[name] = sha
    require(set(sums) == set(artifacts) | {"build-manifest.yaml", "build.log"},
            "SHA256SUMS must cover exactly the manifest, log and declared artifacts")
    for name, expected in sums.items():
        actual = (hashlib.sha256(manifest_bytes).hexdigest() if name == path.name
                  else digest(relative_file(root, name)))
        require(actual == expected, f"receipt hash mismatch: {name}")

    identity = mapping(receipt.get("identity_used"), "identity_used")
    scheme = mapping(receipt.get("url_scheme"), "url_scheme")
    private_scheme = nonempty(scheme.get("configured_url_scheme"), "configured_url_scheme")
    require(re.fullmatch(r"[a-z][a-z0-9+.-]{0,39}", private_scheme) is not None
            and private_scheme != "imboy" and scheme.get("vendor_scheme_inherited") is False,
            "F14 private-scheme evidence cannot accept vendor scheme inheritance")
    artifact_checks = mapping(receipt.get("artifact_checks"), "artifact_checks")
    registered = nonempty(artifact_checks.get("android_apk_url_schemes"), "APK URL schemes")
    registered = {value.strip() for value in registered.split(",")}
    require(scheme.get("url_scheme_validation_status") == "verified"
            and private_scheme in registered and "imboy" not in registered
            and artifact_checks.get("android_apk_check_tool") in
            {"apkanalyzer manifest print", "aapt2 dump xmltree"},
            "current APK must have its own F12/F13 scheme checks")
    subject = {
        "run_id": nonempty(receipt.get("run_id"), "run_id"),
        "manifest_sha256": sums["build-manifest.yaml"],
        "checksums_sha256": hashlib.sha256(checksums_bytes).hexdigest(),
        "source_commit": nonempty(receipt.get("source_commit"), "source_commit"),
        "customer_id": nonempty(receipt.get("customer_id"), "customer_id"),
        "environment": nonempty(receipt.get("environment"), "environment"),
        "platform": "android",
        "application_id": nonempty(identity.get("android_application_id"), "application_id"),
        "url_scheme": private_scheme,
        "artifact_sha256": sums[APK],
    }
    require(re.fullmatch(r"[0-9a-f]{40}", subject["source_commit"]) is not None,
            "source_commit must be a full Git SHA")
    require(subject["environment"] in {"development", "staging", "production"},
            "unknown build environment")
    generated = utc_time(receipt.get("generated_at_utc"), "generated_at_utc")
    return {"path": str(path), "checksums_sha256": subject["checksums_sha256"],
            "subject": subject}, generated


def checked_attachment(root, value, name):
    value = mapping(value, name)
    path = relative_file(root, value.get("path"))
    require(path.stat().st_size > 0, f"{name} must not be empty")
    require(digest(path) == value.get("sha256"), f"{name} hash mismatch")
    return {"path": value["path"], "sha256": value["sha256"]}


def assess(origin, candidate, evidence, reviewer):
    now = datetime.now(timezone.utc)
    decision = {
        "schema_version": 1, "test_id": TEST_ID, "inheritance_policy": POLICY,
        "status": PENDING, "reviewer": reviewer,
        "assessed_at_utc": now.isoformat().replace("+00:00", "Z"),
        "assessor_sha256": digest(Path(__file__)),
        "input_paths": {"origin": str(Path(origin).absolute()),
                        "candidate": str(Path(candidate).absolute()),
                        "evidence": str(Path(evidence).absolute())},
        "evidence_kind": "reviewed-attestation",
        "limitations": "Only the recorded physical device/OS and vendor APK are covered; this tool does not run device tests.",
    }
    try:
        nonempty(reviewer, "reviewer")
        original, generated = read_receipt(origin)
        decision["origin"] = original
        target, target_generated = read_receipt(candidate)
        decision["candidate"] = target
        require(generated <= now and target_generated <= now, "receipt timestamp is in the future")
        path = Path(evidence).absolute()
        path = relative_file(path.parent.resolve(), path.name)
        raw = path.read_bytes()
        decision["evidence_sha256"] = hashlib.sha256(raw).hexdigest()
        record = mapping(json.loads(raw, object_pairs_hook=unique_mapping), "evidence")
        require(type(record.get("schema_version")) is int and record["schema_version"] == 1
                and record.get("test_id") == TEST_ID, "unsupported device evidence schema/test")
        require(record.get("result") == "PASS", "original device test did not pass")
        require(record.get("subject") == original["subject"], "device evidence does not bind the original receipt")
        tested = utc_time(record.get("tested_at_utc"), "tested_at_utc")
        require(generated <= tested <= now, "device test must follow the original build and cannot be in the future")
        nonempty(record.get("tested_by"), "tested_by")
        device = mapping(record.get("device"), "device")
        require(device.get("kind") == "physical", "physical Android device evidence is required")
        for key in ("id", "model", "os"):
            nonempty(device.get(key), f"device.{key}")
        require(type(device.get("api_level")) is int and device["api_level"] > 0,
                "device.api_level must be a positive integer")
        vendor = mapping(record.get("vendor"), "vendor")
        nonempty(vendor.get("application_id"), "vendor.application_id")
        nonempty(vendor.get("version"), "vendor.version")
        require(vendor.get("url_scheme") == "imboy"
                and vendor["application_id"] != original["subject"]["application_id"],
                "vendor must be a separate app owning the imboy scheme")
        checked_attachment(path.parent, vendor.get("artifact"), "vendor APK")
        require(vendor["artifact"]["sha256"] != original["subject"]["artifact_sha256"],
                "vendor and customer APKs must be distinct")
        checks = mapping(record.get("checks"), "checks")
        require(all(checks.get(check) == "PASS" for check in CHECKS),
                "all three F14 coexistence checks must pass")
        logs = record.get("logs")
        require(isinstance(logs, list) and len(logs) > 0, "raw device logs are required")
        verified_logs = [checked_attachment(path.parent, log, "raw device log") for log in logs]
        require(len({log["path"] for log in verified_logs}) == len(verified_logs),
                "duplicate raw device log")
        # Never consume an inherited decision as original device evidence.
        # The subject equality above and required attestation fields bind this
        # decision directly to the original test, not to a chain of statuses.
        before, after = original["subject"], target["subject"]
        for key in ("customer_id", "environment", "platform", "application_id", "url_scheme", "artifact_sha256"):
            require(before[key] == after[key], f"inheritance scope mismatch: {key}")
        require(before["run_id"] != after["run_id"] or
                (before["manifest_sha256"] == after["manifest_sha256"]
                 and before["checksums_sha256"] == after["checksums_sha256"]),
                "same run_id has different sealed receipt contents")
        decision["verified_scope"] = {"platform": "android", "device": device, "vendor": vendor,
                                      "customer_id": after["customer_id"], "environment": after["environment"],
                                      "application_id": after["application_id"], "url_scheme": after["url_scheme"],
                                      "artifact_sha256": after["artifact_sha256"]}
        decision["attestation"] = {"tested_at_utc": record["tested_at_utc"], "tested_by": record["tested_by"],
                                   "checks": checks, "logs": verified_logs}
        direct = before["manifest_sha256"] == after["manifest_sha256"]
        decision["status"] = "DEVICE_TEST_VERIFIED" if direct else "DEVICE_TEST_INHERITED"
        decision["reason"] = ("direct reviewed evidence for this sealed receipt" if direct else
                              "same customer, environment, Android identity and exact APK bytes; original device/vendor scope retained")
    except (ValueError, OSError, yaml.YAMLError, TypeError) as exc:
        decision["reason"] = str(exc)
    return decision


def publish_decision(output, decision, receipts):
    path = Path(output).absolute()
    resolved = path.resolve()
    for receipt in receipts:
        root = Path(receipt).resolve().parent
        require(root != resolved and root not in resolved.parents,
                "acceptance decisions must be outside sealed receipt directories")
    path.parent.mkdir(parents=True, exist_ok=True)
    # Write completely, then publish with a no-overwrite atomic hard link.
    # Existing decisions (including rejected ones) must remain immutable.
    temporary = None
    try:
        with tempfile.NamedTemporaryFile(mode="w", encoding="utf-8", dir=path.parent,
                                         prefix=".device-evidence-", delete=False) as stream:
            temporary = Path(stream.name)
            json.dump(decision, stream, ensure_ascii=False, indent=2, allow_nan=False)
            stream.write("\n")
            stream.flush()
            os.fsync(stream.fileno())
        os.link(temporary, path)
    finally:
        if temporary is not None:
            temporary.unlink(missing_ok=True)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    for flag in ("origin", "candidate", "evidence", "reviewer", "output"):
        parser.add_argument("--" + flag, required=True)
    args = parser.parse_args(argv)
    decision = assess(args.origin, args.candidate, args.evidence, args.reviewer)
    try:
        publish_decision(args.output, decision, (args.origin, args.candidate))
    except (ValueError, OSError) as exc:
        print(f"device evidence decision not published: {exc}", file=sys.stderr)
        return 2
    print(f"{decision['status']}: {decision['reason']}")
    return 1 if decision["status"] == PENDING else 0


if __name__ == "__main__":
    sys.exit(main())
