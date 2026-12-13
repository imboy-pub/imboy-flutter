#!/usr/bin/env bash
# Integration tests for the changed-file Dart size ratchet.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
CHECKER="$ROOT/scripts/quality/check_file_size_ratchet.sh"
TMP="$(mktemp -d)"
OUT=$(mktemp)
trap 'rm -rf "$TMP"; rm -f "$OUT"' EXIT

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

expect_exit() {
  local expected="$1" actual=0
  shift
  (cd "$TMP" && "$@") >"$OUT" 2>&1 || actual=$?
  if [ "$actual" -ne "$expected" ]; then
    cat "$OUT"
    echo "Expected exit $expected, got $actual" >&2
    exit 1
  fi
}

run_expect() {
  expect_exit "$1" bash scripts/quality/check_file_size_ratchet.sh --base "$2" --head "${3:-HEAD}"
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
# Real ceiling_for() paths: one carries debt at base, one is absent.
write_lines "$TMP/lib/service/websocket.dart" 1905
commit_all "base"
BASE="$(git -C "$TMP" rev-parse HEAD)"
run_expect 0 "$BASE"
run_expect 2 "missing-base-revision"
run_expect 2 "$BASE" "missing-head-revision"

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

# A file named in ceiling_for() may grow up to its explicit ceiling and no further.
reset_base
write_lines "$TMP/lib/service/websocket.dart" 2000
commit_all "listed legacy file reaches its ceiling"
run_expect 0 "$BASE"
grep -Fq 'PASS: lib/service/websocket.dart (1905 -> 2000 lines; still above 1200)' "$OUT"

reset_base
write_lines "$TMP/lib/service/websocket.dart" 2001
commit_all "listed legacy file passes its ceiling"
run_expect 1 "$BASE"
grep -Fq 'GROW lib/service/websocket.dart (1905 -> 2001 lines; limit 1200)' "$OUT"

# A ceiling never admits a new file, even at a listed path.
reset_base
write_lines "$TMP/lib/service/message_s2c.dart" 2744
commit_all "new file at a listed path"
run_expect 1 "$BASE"
grep -Fq 'NEW lib/service/message_s2c.dart (2744 lines; limit 1200)' "$OUT"

# Both branch tips fit separately; the actual two-parent checkout exceeds 1200.
reset_base
seq 1190 > "$TMP/lib/parallel.dart"
commit_all "fork point"
fork=$(git -C "$TMP" rev-parse HEAD)
git -C "$TMP" checkout -qb feature
for i in {1..10}; do echo "feature-$i"; done >> "$TMP/lib/parallel.dart"
commit_all "feature appends ten"
run_expect 0 "$fork"
git -C "$TMP" checkout -qb target "$fork"
{ seq -10 -1; cat "$TMP/lib/parallel.dart"; } > "$TMP/new"
mv "$TMP/new" "$TMP/lib/parallel.dart"
commit_all "target prepends ten"
run_expect 0 "$fork"
git -C "$TMP" merge -q --no-ff feature -m "test merge"
run_expect 1 HEAD^1 HEAD

# A same-tier rename preserves debt and the tightened count follows its new path.
git -C "$TMP" mv lib/legacy.dart 'lib/renamed legacy.dart'
write_lines "$TMP/lib/renamed legacy.dart" 1250
commit_all "rename and shrink"
run_expect 0 HEAD^1
write_lines "$TMP/lib/renamed legacy.dart" 1260
commit_all "grow from the tighter count"
run_expect 1 HEAD^1

# Moving test debt into production and copying production debt create new
# destinations under the production cap, even when the source contents match.
reset_base
git -C "$TMP" mv test/legacy_test.dart lib/former_test.dart
commit_all "move test debt to production"
run_expect 1 "$BASE"
grep -Fq 'NEW lib/former_test.dart (2100 lines; limit 1200)' "$OUT"
reset_base
cp "$TMP/lib/legacy.dart" "$TMP/lib/copy.dart"
commit_all "copy production debt"
run_expect 1 "$BASE"
grep -Fq 'NEW lib/copy.dart (1300 lines; limit 1200)' "$OUT"

# Reuse the actual PR step so switching it back to the raw feature tip fails
# this regression too. The test needs only the Bash, Git and Python already used.
pr_step=$(python3 - "$ROOT/.github/workflows/quality.yml" <<'PYTHON'
from pathlib import Path
import re
import sys
import textwrap

source = Path(sys.argv[1]).read_text()
header = "      - name: File size ratchet gate (production 1200 / tests 2000)\n"
step = source.split(header, 1)[1].split("\n      - ", 1)[0]
run = re.search(r"^        run: \|\n((?:          [^\n]*\n)+)", step, re.MULTILINE)
if not run:
    sys.exit("Missing the PR file-size gate run block")
print(textwrap.dedent(run[1]))
PYTHON
)

pr_expect() {
  local sha
  sha=$(git -C "$TMP" rev-parse HEAD)
  expect_exit "$1" env GITHUB_EVENT_NAME=pull_request GITHUB_SHA="${4:-$sha}" \
    PR_BASE="$2" PR_HEAD="$3" bash -e -o pipefail -c "$pr_step"
}

# Both branches remove lines 301..500. The target adds 100 separate lines;
# the feature adds 50 elsewhere. Git takes the deletion once and both additions.
reset_base
parallel="$TMP/lib/over_limit.dart"
seq 1500 > "$parallel"
commit_all "parallel ancestor"
ancestor=$(git -C "$TMP" rev-parse HEAD)
edit_parallel() {
  awk -v after="$1" -v added="$2" '
    NR <= 300 || NR > 500 { print }
    NR == after { for (i = 1; i <= added; i++) print "insert " after " " i }
  ' "$parallel" > "$TMP/.git/parallel-edit"
  mv "$TMP/.git/parallel-edit" "$parallel"
}

edit_parallel 1000 100
commit_all "main shrinks to 1400"
main=$(git -C "$TMP" rev-parse HEAD)
[ "$(wc -l < "$parallel")" -eq 1400 ]
run_expect 0 "$ancestor"

git -C "$TMP" checkout -q --detach "$ancestor"
edit_parallel 1250 50
commit_all "feature shrinks to 1350"
feature=$(git -C "$TMP" rev-parse HEAD)
[ "$(wc -l < "$parallel")" -eq 1350 ]
run_expect 0 "$ancestor"
pr_expect 2 "$main" "$feature"  # A raw feature tip cannot certify a merge.
git -C "$TMP" checkout -q --detach "$main"
git -C "$TMP" merge -q --no-ff "$feature" -m "test reductions"
[ "$(wc -l < "$parallel")" -eq 1450 ]
pr_expect 1 "$main" "$feature"
grep -Fq 'GROW lib/over_limit.dart (1400 -> 1450 lines; limit 1200)' "$OUT"
pr_expect 2 "$ancestor" "$feature"       # Stale target SHA.
pr_expect 2 "$main" "$ancestor"          # Stale feature SHA.
pr_expect 2 "$main" "$feature" "$main"   # Wrong checkout.

# A behind branch merging an independent file at the limit still passes.
git -C "$TMP" checkout -q --detach "$ancestor"
write_lines "$TMP/lib/valid.dart" 1200
commit_all "independent feature"
independent=$(git -C "$TMP" rev-parse HEAD)
git -C "$TMP" checkout -q --detach "$main"
git -C "$TMP" merge -q --no-ff "$independent" -m "valid merge"
pr_expect 0 "$main" "$independent"

# An add/add conflict produces no candidate. Neither the old target nor a
# stale merge checkout can stand in for these two tips.
echo main > "$TMP/lib/conflict.dart"
commit_all "target conflict edit"
conflict_base=$(git -C "$TMP" rev-parse HEAD)
git -C "$TMP" checkout -q --detach "$independent"
echo feature > "$TMP/lib/conflict.dart"
commit_all "feature conflict edit"
conflict_head=$(git -C "$TMP" rev-parse HEAD)
git -C "$TMP" checkout -q --detach "$conflict_base"
if git -C "$TMP" merge -q --no-ff "$conflict_head" -m "conflicted merge"; then
  echo "Expected an add/add conflict" >&2
  exit 1
fi
[ -n "$(git -C "$TMP" ls-files -u -- lib/conflict.dart)" ]
pr_expect 2 "$conflict_base" "$conflict_head"
git -C "$TMP" merge --abort

# Inject failures at each Git scan boundary. A failed read must not look empty.
real_git=$(command -v git)
mkdir -p "$TMP/shim"
cat > "$TMP/shim/git" <<'SH'
#!/bin/sh
if [ "$1" = "$FAIL_SUBCOMMAND" ]; then exit 42; fi
exec "$REAL_GIT" "$@"
SH
chmod +x "$TMP/shim/git"
for operation in diff cat-file; do
  PATH="$TMP/shim:$PATH" REAL_GIT="$real_git" FAIL_SUBCOMMAND="$operation" run_expect 2 HEAD^1
done

echo "PASS: file-size boundaries, ceilings, parallel reductions, identity, conflicts, rename and scan failures"
