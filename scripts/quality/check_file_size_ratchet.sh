#!/usr/bin/env bash
# Changed-file Dart size ratchet shared by IMBoy repositories.
#
# Production Dart: 1200 lines.
# test/ and integration_test/ Dart: 2000 lines.
#
# New over-limit files fail. Existing over-limit files may only shrink.
# Unchanged historical debt is not required to be removed in one PR.
# The legacy file_size_baseline.txt is retained for audit history only.
#
# Usage:
#   bash scripts/quality/check_file_size_ratchet.sh --base <base-sha> --head <head-sha>
# Exit codes: 0 PASS / 1 policy violation / 2 BLOCKED / 64 usage error
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$REPO_ROOT"

PRODUCTION_MAX_LINES=1200
TEST_MAX_LINES=2000
BASE=""
HEAD=""

while [ "$#" -gt 0 ]; do
  case "$1" in
    --base)
      [ "$#" -ge 2 ] || { echo "missing value for --base" >&2; exit 64; }
      BASE="$2"; shift 2 ;;
    --head)
      [ "$#" -ge 2 ] || { echo "missing value for --head" >&2; exit 64; }
      HEAD="$2"; shift 2 ;;
    *)
      echo "usage: bash $0 --base <base-sha> --head <head-sha>" >&2
      exit 64 ;;
  esac
done

[ -n "$BASE" ] && [ -n "$HEAD" ] || {
  echo "usage: bash $0 --base <base-sha> --head <head-sha>" >&2
  exit 64
}

git rev-parse --verify "$BASE^{commit}" >/dev/null 2>&1 || {
  echo "BLOCKED: base revision is unavailable: $BASE" >&2
  exit 2
}
git rev-parse --verify "$HEAD^{commit}" >/dev/null 2>&1 || {
  echo "BLOCKED: head revision is unavailable: $HEAD" >&2
  exit 2
}

DIFF_FILE="$(mktemp)"
trap 'rm -f "$DIFF_FILE"' EXIT
if ! git diff --name-only -z --diff-filter=ACMR "$BASE...$HEAD" -- '*.dart' >"$DIFF_FILE"; then
  echo "BLOCKED: git diff could not enumerate changed Dart files" >&2
  exit 2
fi
mapfile -d '' -t CHANGED_FILES < "$DIFF_FILE"

CHECKED=0
FAILURES=0

for FILE in "${CHANGED_FILES[@]}"; do
  case "$FILE" in
    *.g.dart|*.freezed.dart|*.gr.dart|*.pb.dart|*.pbenum.dart|*.pbjson.dart|*.pbserver.dart|plugin/*|build/*|.dart_tool/*)
      continue ;;
  esac

  case "$FILE" in
    test/*|integration_test/*)
      LIMIT="$TEST_MAX_LINES" ;;
    *)
      LIMIT="$PRODUCTION_MAX_LINES" ;;
  esac

  NEW_LINES="$(git show "$HEAD:$FILE" | awk 'END { print NR + 0 }')"
  CHECKED=$((CHECKED + 1))
  if [ "$NEW_LINES" -le "$LIMIT" ]; then
    continue
  fi

  if git cat-file -e "$BASE:$FILE" 2>/dev/null; then
    OLD_LINES="$(git show "$BASE:$FILE" | awk 'END { print NR + 0 }')"
  else
    OLD_LINES=0
  fi

  if [ "$OLD_LINES" -eq 0 ]; then
    echo "FAIL: NEW $FILE ($NEW_LINES lines; limit $LIMIT)"
    FAILURES=$((FAILURES + 1))
  elif [ "$NEW_LINES" -gt "$OLD_LINES" ]; then
    echo "FAIL: GROW $FILE ($OLD_LINES -> $NEW_LINES lines; limit $LIMIT)"
    FAILURES=$((FAILURES + 1))
  else
    echo "PASS: SHRINK $FILE ($OLD_LINES -> $NEW_LINES lines; still above $LIMIT)"
  fi
done

echo "File-size ratchet: production=$PRODUCTION_MAX_LINES / tests=$TEST_MAX_LINES; changed Dart files checked=$CHECKED"
if [ "$FAILURES" -gt 0 ]; then
  echo "RESULT: FAIL ($FAILURES violation(s))"
  exit 1
fi

echo "RESULT: PASS (no new over-limit files and no growth in existing over-limit files)"
exit 0
