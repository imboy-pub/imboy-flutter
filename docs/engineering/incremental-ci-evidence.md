# Incremental CI and historical evidence protocol v1

- Impact analysis is conservative. Unknown paths, workflow definitions, build scripts, dependency lockfiles, toolchains, migrations, security/authentication boundaries and release assets force full validation.
- Impact analysis is not a test result.
- A historical PASS may only be inherited when scope input fingerprint, workflow fingerprint, toolchain, test/config inputs, artifact digest and trusted provenance all match.
- Only successful receipts published from protected main are eligible for inheritance. PR-generated receipts are never inheritance sources.
- Missing, stale, malformed, duplicate, failed, cancelled, expired or unverifiable receipts fail closed and trigger execution.
- Final aggregation runs on the current HEAD. No skipped test may be represented as PASS.
- Existing required CI remains unchanged until receipt publishing, trusted-main storage, digest verification and shadow-mode validation are complete.

## Rollout
1. Report-only impact analysis.
2. Publish per-scope receipts after existing jobs pass.
3. Store trusted-main receipts and verify them on PRs.
4. Add current-HEAD final evidence aggregation as a required check.
5. Enable selective execution only after at least 14 days of shadow-mode comparison with zero false skips.
6. Keep scheduled full-suite validation and run it for release candidates and high-risk changes.
