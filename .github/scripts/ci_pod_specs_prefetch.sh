#!/usr/bin/env bash
# CocoaPods Specs 镜像预取（限定仓库、带命令级超时和有界重试）。
#
# Podfile 使用 Tsinghua Specs 镜像。首次运行只需 clone 该镜像；缓存命中时
# 只更新这个镜像，不能无参数执行 `pod repo update`（它会更新所有本机源）。
# 每次 clone/update 都受命令级超时约束，并终止 pod/git 子进程组，避免 CI
# 在镜像连接挂起时一直停留在预取步骤。
set -euo pipefail

mirror_name='tsinghua-git-cocoapods'
mirror_url='https://mirrors.tuna.tsinghua.edu.cn/git/CocoaPods/Specs.git'
mirror_dir="$HOME/.cocoapods/repos/$mirror_name"
command_timeout_seconds="${POD_PREFETCH_COMMAND_TIMEOUT_SECONDS:-1200}"
retry_delay_seconds="${POD_PREFETCH_RETRY_DELAY_SECONDS:-20}"

if [[ ! "$command_timeout_seconds" =~ ^[1-9][0-9]*$ ]]; then
  echo '::error::POD_PREFETCH_COMMAND_TIMEOUT_SECONDS must be a positive integer.' >&2
  exit 64
fi
if [[ ! "$retry_delay_seconds" =~ ^[0-9]+$ ]]; then
  echo '::error::POD_PREFETCH_RETRY_DELAY_SECONDS must be a non-negative integer.' >&2
  exit 64
fi

run_bounded() {
  python3 - "$command_timeout_seconds" "$@" <<'PY'
import os
import signal
import subprocess
import sys

seconds = int(sys.argv[1])
command = sys.argv[2:]
try:
    process = subprocess.Popen(command, start_new_session=True)
except OSError as error:
    print(f"[ci_pod_specs_prefetch] unable to start {command[0]}: {error}", file=sys.stderr)
    raise SystemExit(127)

try:
    return_code = process.wait(timeout=seconds)
except subprocess.TimeoutExpired:
    print(
        f"[ci_pod_specs_prefetch] command timed out after {seconds}s: {command[0]}",
        file=sys.stderr,
    )
    try:
        os.killpg(process.pid, signal.SIGTERM)
    except ProcessLookupError:
        pass
    try:
        process.wait(timeout=5)
    except subprocess.TimeoutExpired:
        try:
            os.killpg(process.pid, signal.SIGKILL)
        except ProcessLookupError:
            pass
        process.wait()
    raise SystemExit(124)

raise SystemExit(return_code)
PY
}

prefetch_once() {
  if [[ -d "$mirror_dir" ]]; then
    # 更新缓存中的目标镜像，不触碰其它本机 Specs 源。
    run_bounded pod repo update "$mirror_name"
  else
    # repo add 执行完整 clone，成功后已位于远端 HEAD，无需紧接着再 update。
    run_bounded pod repo add "$mirror_name" "$mirror_url"
  fi
}

for attempt in 1 2 3; do
  echo "[ci_pod_specs_prefetch] Attempt $attempt/3"
  if prefetch_once; then
    echo "[ci_pod_specs_prefetch] specs mirror ready: $mirror_dir"
    exit 0
  fi
  rm -rf "$mirror_dir"
  sleep $((attempt * retry_delay_seconds))
done

echo "::error::CocoaPods Specs 镜像预取 3 次均失败或超时（$mirror_url）" >&2
exit 1
