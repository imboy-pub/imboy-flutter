"""Keep CocoaPods source configuration independent of a Git Specs mirror."""
import hashlib
from pathlib import Path
import unittest


ROOT = Path(__file__).resolve().parents[2]
CDN = "https://cdn.cocoapods.org/"
LEGACY_HOST = "mirrors." + "tuna.tsinghua.edu.cn"
RETIRED_PREFETCH = "ci_pod_specs_" + "prefetch.sh"


class CocoaPodsSourcePolicyTest(unittest.TestCase):
    def test_native_podfiles_use_the_official_cdn(self):
        for platform in ("ios", "macos"):
            with self.subTest(platform=platform):
                podfile = (ROOT / platform / "Podfile").read_text(encoding="utf-8")
                self.assertIn(f"source '{CDN}'", podfile)
                self.assertNotIn(LEGACY_HOST, podfile)
                self.assertNotIn("github.com/CocoaPods/Specs.git", podfile)

    def test_lockfiles_pin_specs_to_the_same_cdn_and_current_podfile(self):
        for platform in ("ios", "macos"):
            with self.subTest(platform=platform):
                podfile = (ROOT / platform / "Podfile").read_bytes()
                lockfile = (ROOT / platform / "Podfile.lock").read_text(encoding="utf-8")
                # CocoaPods 1.16 serializes the official CDN-backed Specs
                # source under its canonical local repo alias, `trunk`, rather
                # than repeating the CDN URL in SPEC REPOS. The Podfile above
                # is the URL source of truth; the lockfile must retain that
                # canonical source entry and must not point at the retired mirror.
                self.assertIn("SPEC REPOS:\n  trunk:\n", lockfile)
                self.assertNotIn(LEGACY_HOST, lockfile)
                checksum = hashlib.sha1(podfile).hexdigest()
                self.assertIn(f"PODFILE CHECKSUM: {checksum}", lockfile)

    def test_ci_does_not_clone_or_cache_a_git_specs_mirror(self):
        for workflow in (".github/workflows/ci.yml", ".github/workflows/buildapp.yml"):
            with self.subTest(workflow=workflow):
                content = (ROOT / workflow).read_text(encoding="utf-8")
                self.assertNotIn(RETIRED_PREFETCH, content)
                self.assertNotIn("cocoapods-repos-", content)
                self.assertNotIn(LEGACY_HOST, content)


if __name__ == "__main__":
    unittest.main()
