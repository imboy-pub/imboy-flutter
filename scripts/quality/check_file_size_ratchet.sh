#!/usr/bin/env bash
# Changed-file Dart size ratchet shared by IMBoy repositories.
#
# Production Dart: 1200 lines.
# test/ and integration_test/ Dart: 2000 lines.
#
# New over-limit files fail. Existing over-limit files must not grow, unless
# the file is listed in ceiling_for() with an explicit ceiling.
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

blocked() {
  echo "BLOCKED: $*" >&2
  exit 2
}

BASE=$(git rev-parse --verify --end-of-options "$BASE^{commit}") || blocked "base revision is unavailable"
HEAD=$(git rev-parse --verify --end-of-options "$HEAD^{commit}") || blocked "head revision is unavailable"

limit_for() {
  case "$1" in
    *.g.dart|*.freezed.dart|*.gr.dart|*.pb.dart|*.pbenum.dart|*.pbjson.dart|*.pbserver.dart|plugin/*|build/*|.dart_tool/*)
      echo 0 ;;
    test/*.dart|integration_test/*.dart) echo "$TEST_MAX_LINES" ;;
    *.dart) echo "$PRODUCTION_MAX_LINES" ;;
    *) echo 0 ;;
  esac
}

lines_at() {
  git cat-file blob "$1:$2" | awk 'END { print NR + 0 }'
}

# Ceilings for named pre-existing files (owner decision 2026-12-13). A listed
# file may grow up to its ceiling instead of "must not grow"; every other file
# keeps the strict rule and new files get no ceiling.
ceiling_for() {
  case "$1" in
    lib/page/chat/chat/chat_provider.dart) echo 1700 ;;
    lib/page/chat/chat/services/chat_network_service.dart) echo 1600 ;;
    lib/page/chat/p2p_call_screen/p2p_call_screen_page.dart) echo 1400 ;;
    lib/page/moment/moment_detail_page.dart) echo 1500 ;;
    lib/page/moment/moment_feed_page.dart) echo 1500 ;;
    lib/service/channel_service.dart) echo 2200 ;;
    lib/service/e2ee_service.dart) echo 1500 ;;
    lib/service/message.dart) echo 1900 ;;
    lib/service/message_actions.dart) echo 1300 ;;
    lib/service/message_s2c.dart) echo 2800 ;;
    lib/service/websocket.dart) echo 2000 ;;
    test/unit_test/service/channel_service_operations_test.dart) echo 2900 ;;
    *) echo 0 ;;
  esac
}

DIFF_FILE="$(mktemp)" || blocked "cannot create scan file"
trap 'rm -f "$DIFF_FILE"' EXIT
git diff --name-status --find-renames -z --diff-filter=ACMRT "$BASE" "$HEAD" -- '*.dart' >"$DIFF_FILE" ||
  blocked "git diff could not enumerate changed Dart files"

CHECKED=0
FAILURES=0
while IFS= read -r -d '' STATUS; do
  IFS= read -r -d '' FILE || blocked "incomplete diff record"
  OLD_FILE="$FILE"
  case "$STATUS" in
    R*|C*) IFS= read -r -d '' FILE || blocked "incomplete rename/copy record" ;;
  esac
  LIMIT=$(limit_for "$FILE")
  [ "$LIMIT" -ne 0 ] || continue
  NEW_LINES=$(lines_at "$HEAD" "$FILE") || blocked "cannot count head blob: $FILE"
  CHECKED=$((CHECKED + 1))
  [ "$NEW_LINES" -gt "$LIMIT" ] || continue

  OLD_LINES=0
  case "$STATUS" in
    M|R*)
      if [ "$(limit_for "$OLD_FILE")" = "$LIMIT" ]; then
        OLD_LINES=$(lines_at "$BASE" "$OLD_FILE") || blocked "cannot count base blob: $OLD_FILE"
      fi ;;
  esac
  if [ "$OLD_LINES" -eq 0 ]; then
    echo "FAIL: NEW $FILE ($NEW_LINES lines; limit $LIMIT)"
    FAILURES=$((FAILURES + 1))
  else
    # Listed files get their explicit ceiling; every other file keeps the
    # base size as the allowance.
    CEILING=$(ceiling_for "$FILE")
    [ "$CEILING" -ge "$OLD_LINES" ] || CEILING=$OLD_LINES
    if [ "$NEW_LINES" -gt "$CEILING" ]; then
      echo "FAIL: GROW $FILE ($OLD_LINES -> $NEW_LINES lines; limit $LIMIT)"
      FAILURES=$((FAILURES + 1))
    else
      echo "PASS: $FILE ($OLD_LINES -> $NEW_LINES lines; still above $LIMIT)"
    fi
  fi
done < "$DIFF_FILE"

echo "File-size ratchet: production=$PRODUCTION_MAX_LINES / tests=$TEST_MAX_LINES; changed Dart files checked=$CHECKED"
if [ "$FAILURES" -gt 0 ]; then
  echo "RESULT: FAIL ($FAILURES violation(s))"
  exit 1
fi

echo "RESULT: PASS (no new over-limit files and no growth in existing over-limit files)"
exit 0
