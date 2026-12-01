#!/usr/bin/env bash
set -euo pipefail
script="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/ci_pod_specs_prefetch.sh"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fake_bin="$tmp/bin"
mkdir -p "$fake_bin"
cat > "$fake_bin/pod" <<'POD'
#!/usr/bin/env bash
set -euo pipefail
printf '%s\n' "$*" >> "$POD_LOG"
if [[ "${POD_MODE:-success}" == timeout ]]; then
  sleep 30
fi
if [[ "$1" == repo && "$2" == add ]]; then
  mkdir -p "$HOME/.cocoapods/repos/$3"
fi
POD
chmod +x "$fake_bin/pod"

# Cached mirror updates only the named source.
cached_home="$tmp/cached-home"
mkdir -p "$cached_home/.cocoapods/repos/tsinghua-git-cocoapods"
POD_LOG="$tmp/cached.log" HOME="$cached_home" PATH="$fake_bin:$PATH" \
  bash "$script" >/dev/null
[[ "$(cat "$tmp/cached.log")" == 'repo update tsinghua-git-cocoapods' ]]

# A fresh mirror is cloned once; no redundant all-repos update follows.
fresh_home="$tmp/fresh-home"
POD_LOG="$tmp/fresh.log" HOME="$fresh_home" PATH="$fake_bin:$PATH" \
  bash "$script" >/dev/null
[[ "$(cat "$tmp/fresh.log")" == 'repo add tsinghua-git-cocoapods https://mirrors.tuna.tsinghua.edu.cn/git/CocoaPods/Specs.git' ]]

# A hung pod process is killed and retried three times within the configured bound.
timeout_home="$tmp/timeout-home"
set +e
POD_LOG="$tmp/timeout.log" POD_MODE=timeout \
  POD_PREFETCH_COMMAND_TIMEOUT_SECONDS=1 POD_PREFETCH_RETRY_DELAY_SECONDS=0 \
  HOME="$timeout_home" PATH="$fake_bin:$PATH" \
  bash "$script" >"$tmp/timeout.out" 2>&1
status=$?
set -e
[[ "$status" -ne 0 ]]
[[ "$(grep -c 'command timed out after 1s' "$tmp/timeout.out")" -eq 3 ]]
[[ "$(wc -l < "$tmp/timeout.log" | tr -d ' ')" -eq 3 ]]

echo 'CocoaPods Specs prefetch regression tests: PASS (cached scope, fresh clone, bounded timeout/retry)'
