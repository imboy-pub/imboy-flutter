#!/usr/bin/env bash
# Integration tests for the changed-file Dart size ratchet.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
CHECKER="$ROOT/scripts/quality/check_file_size_ratchet.sh"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

mkdir -p "$TMP/scripts/quality" "$TMP/lib" "$TMP/test" "$TMP/integration_test"
cp "$CHECKER" "$TMP/scripts/quality/check_file_size_ratchet.sh"

git -C "$TMP" init -q
git -C "$TMP" config user.name "Ratchet Test"
git -C "$TMP" config user.email "ratchet-test@example.invalid"

write_lines() {
  python3 - "$1" "$2" <<'PY'
from pathlib import Path
import sys
path = Path(sys.argv[1])
count = int(sys.argv[2])
path.parent.mkdir(parents=True, exist_ok=True)
path.write_text("x\n" * count, encoding="utf-8")
PY
}

commit_all() {
  git -C "$TMP" add .
  git -C "$TMP" commit -qm "$1"
}

run_expect() {
  local expected="$1"
  local base="$2"
  local head
  head="$(git -C "$TMP" rev-parse HEAD)"
  set +e
  (cd "$TMP" && bash scripts/quality/check_file_size_ratchet.sh --base "$base" --head "$head") >"$TMP/output.txt" 2>&1
  local actual=$?
  set -e
  if [ "$actual" -ne "$expected" ]; then
    cat "$TMP/output.txt"
    echo "Expected exit $expected, got $actual" >&2
    exit 1
  fi
}

reset_base() {
  git -C "$TMP" reset --hard "$BASE" >/dev/null
  git -C "$TMP" clean -fdq
}

# Baseline contains exact-boundary files and pre-existing oversized debt.
write_lines "$TMP/lib/production_boundary.dart" 1200
write_lines "$TMP/test/unit_boundary_test.dart" 2000
write_lines "$TMP/integration_test/integration_boundary_test.dart" 2000
write_lines "$TMP/lib/legacy.dart" 1300
write_lines "$TMP/test/legacy_test.dart" 2100
commit_all "base"
BASE="$(git -C "$TMP" rev-parse HEAD)"
run_expect 0 "$BASE"
run_expect 2 "missing-base-revision"

# New over-limit production file fails.
write_lines "$TMP/lib/new_production.dart" 1201
commit_all "new oversized production file"
run_expect 1 "$BASE"

# New over-limit unit test fails.
reset_base
write_lines "$TMP/test/new_unit_test.dart" 2001
commit_all "new oversized unit test"
run_expect 1 "$BASE"

# New over-limit integration test fails.
reset_base
write_lines "$TMP/integration_test/new_integration_test.dart" 2001
commit_all "new oversized integration test"
run_expect 1 "$BASE"

# Existing oversized production and test files may shrink.
reset_base
write_lines "$TMP/lib/legacy.dart" 1250
write_lines "$TMP/test/legacy_test.dart" 2050
commit_all "shrink historical debt"
run_expect 0 "$BASE"

# Existing oversized files may not grow, even while below historical counts.
reset_base
write_lines "$TMP/lib/legacy.dart" 1301
commit_all "grow historical production debt"
run_expect 1 "$BASE"

reset_base
write_lines "$TMP/test/legacy_test.dart" 2101
commit_all "grow historical test debt"
run_expect 1 "$BASE"

echo "PASS: changed-file ratchet enforces production=1200 and tests=2000"
