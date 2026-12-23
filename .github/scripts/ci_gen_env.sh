#!/usr/bin/env bash
# CI 专用：生成被 .gitignore 排除的 env 配置文件。
# 仓库约定：env_dev.dart/env_pro.dart 源文件与全部 env_*.g.dart 生成物不入库
# （envied 从本地 .env.<环境> 生成，solidified_key 为敏感字段）。
# CI 无本地文件，必须：①从模板恢复源文件 ②写 dummy .env.* ③build_runner 生成。
# ⚠️ 严禁 --build-filter（会误删其余 64 个 .g.dart，事故记录在案）。
#
# NEW-10（2026-12-15）：--check-riverpod 在同一次生成上做 Riverpod 产物漂移
# 检查（生成即检查，不增加第二次完整生成）：
#   生成前 snapshot 已跟踪产物 → 原有一次生成 → 任何 restore 之前比较。
#   漂移非零退出并指出路径；只做字节级产物比较，不复制生成算法。
#   覆盖六类：stale（生成器改写已提交内容，如 _$xxxHash 旧值）/ missing
#   （@riverpod 源无产物）/ 漏提交（产物未跟踪）/ 被忽略产物（check-ignore
#   命中，Riverpod 产物必须入库）/ part owner（产物无对应 part 声明，含
#   channel_detail_provider.dart 这类 part 中的定义）/ generate_for 漏登记
#   （产物源不在 build.yaml）。识别按内容特征（_$xxxHash()），天然覆盖
#   11 个非 _provider 后缀产物（*_page.dart / *_notifier.dart 等）；
#   envied 产物被 gitignore、slang 产物无此特征，均自然排除。
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"

CHECK_RIVERPOD=0
for _arg in "$@"; do
  case "$_arg" in
    --check-riverpod) CHECK_RIVERPOD=1 ;;
    *)
      echo "[ci_gen_env] 未知参数: ${_arg}（仅支持 --check-riverpod）" >&2
      exit 64
      ;;
  esac
done

# ① 源文件（模板内容仅注解，无密钥）
cp .github/templates/env_dev.dart lib/config/env_dev.dart
cp .github/templates/env_pro.dart lib/config/env_pro.dart

# ② dummy .env.*（全部占位值，无真实密钥；SOLIDIFIED_KEY 32 位/IV 16 位对齐格式约定）
write_env() {
  # 已存在（本地开发的真实配置）则跳过，防误覆盖；CI 检出不存在才写入
  if [ -f "$1" ]; then
    echo "[ci_gen_env] $1 已存在，跳过"
    return 0
  fi
  cat > "$1" <<'EOF'
ENV=ci
IOS_APP_ID=
API_BASE_URL=http://127.0.0.1:9800
WS_URL=ws://127.0.0.1:9800/api/v1/ws
SOLIDIFIED_KEY=ci01ci01ci01ci01ci01ci01ci01ci01
SOLIDIFIED_KEY_IV=civ01civ01civ01c
A_MAP_WEBS_KEY=
A_MAP_IOS_KEY=
A_MAP_ANDROID_KEY=
JPUSH_APPKEY=
UPLOAD_BASE_URL=http://127.0.0.1:9800
UPLOAD_SENCE=ci
UP_AUTH_KEY=
AI_TEST_ENABLED=false
ANTHROPIC_API_KEY=
OPENAI_API_KEY=
TEST_PHONE=
TEST_PASSWORD=
TEST_SEARCH_KEYWORD=
EOF
}
write_env .env.dev
write_env .env.pro
write_env .env.local
write_env .env.local_home
write_env .env.local_office

# ---------------------------------------------------------------------------
# ③- NEW-10（--check-riverpod）：生成前 snapshot。
# 顺序合同：snapshot → 生成 → 任何 restore 之前比较。
# 比较语义 = 生成前已跟踪内容 vs 生成器输出；不一致即漂移（生成器确定性
# 已由两轮 clean→生成字节级一致证明，本车道证据）。
# ---------------------------------------------------------------------------
if [ "$CHECK_RIVERPOD" -eq 1 ]; then
  snapshot_dir="$(mktemp -d "${TMPDIR:-/tmp}/riverpod_snapshot.XXXXXX")"
  trap 'rm -rf "$snapshot_dir"' EXIT
  drift_count=0
  # 全部已跟踪 Riverpod 产物（内容特征识别，与文件名无关）
  tracked_riverpod=""
  while IFS= read -r f; do
    if grep -q '_\$[A-Za-z0-9_]*Hash()' "$f"; then
      tracked_riverpod="$tracked_riverpod$f
"
      mkdir -p "$snapshot_dir/$(dirname "$f")"
      cp "$f" "$snapshot_dir/$f"
    fi
  done < <(git ls-files 'lib/*.g.dart' 'lib/**/*.g.dart')
  snapshot_count="$(printf '%s' "$tracked_riverpod" | grep -c . || true)"
  echo "[riverpod-drift] 生成前 snapshot：$snapshot_count 个已跟踪产物"
  # NEW-10b（RC v2.2 r22）：空扫描守卫——snapshot 为 0 说明 Hash 特征扫描
  # 没有识别到任何已跟踪 Riverpod 产物（路径 glob 失效/目录错位等），
  # 此时后续分类全部空转、必然 PASS。拒绝空扫描通过。
  if [ "$snapshot_count" -eq 0 ]; then
    echo "[riverpod-drift] FAIL：已跟踪 Riverpod 产物 snapshot 为空（未识别到任何产物）——拒绝空扫描通过" >&2
    exit 1
  fi
fi

# ③ 生成 .g.dart（全量 build，禁用 --build-filter）
# 测试钩子（@visibleForTesting）：CI_GEN_ENV_BUILD_OVERRIDE 允许 tooling
# 测试以受控的"生成器替身"驱动漂移分类逻辑；生产与 CI 不设置该变量，
# 走真实 build_runner。
# --check-riverpod 必须清增量缓存：build_runner 对"源未变"的产物会跳过
# 重写，外部手改过的 .g.dart（如被手填的 Hash）不会被恢复，漂移将被
# 增量跳过掩盖（负例实证）。清缓存后同一次生成即为全量，不产生第二次生成。
if [ "$CHECK_RIVERPOD" -eq 1 ] && [ -z "${CI_GEN_ENV_BUILD_OVERRIDE:-}" ]; then
  rm -rf .dart_tool/build
fi
if [ -n "${CI_GEN_ENV_BUILD_OVERRIDE:-}" ]; then
  echo "[ci_gen_env] 测试钩子：使用 CI_GEN_ENV_BUILD_OVERRIDE 替代真实生成"
  bash -c "$CI_GEN_ENV_BUILD_OVERRIDE"
else
  flutter pub run build_runner build --delete-conflicting-outputs
fi

# ---------------------------------------------------------------------------
# ④ NEW-10：Riverpod 产物漂移分类比较（生成后、任何 git restore 之前执行）。
# ---------------------------------------------------------------------------
if [ "$CHECK_RIVERPOD" -eq 1 ]; then
  # ④a 期望产出集合：全部 @riverpod/@Riverpod 注解源（仅匹配行首注解，
  #     排除 /// 文档注释与行内引用），沿 part 链归属 owner。
  #     part 文件（如 lib/page/channel/channel_detail_provider.dart）自身的
  #     注解计入其 owner（channel_provider.dart）的产物。
  annotated_sources="$(grep -rlE '^[[:space:]]*@(riverpod|Riverpod)' lib --include='*.dart' | sort -u || true)"
  expected_products=""
  while IFS= read -r src; do
    [ -n "$src" ] || continue
    # part 指令的 uri 相对 owner 文件同目录：只在源文件所在目录找 owner，
    # 避免同 basename 跨目录误归属。
    owner="$(grep -rl "part '$(basename "$src")';" "$(dirname "$src")" --include='*.dart' 2>/dev/null | head -1 || true)"
    holder="${owner:-$src}"
    expected_products="$expected_products${holder%.dart}.g.dart
"
  done <<< "$annotated_sources"
  # 去重：owner 文件自身与其 part 文件都可能带 @riverpod 注解，同一产物
  # 会推导两次（否则缺失/未跟踪会被重复报路径并多计 drift_count）。
  expected_products="$(printf '%s' "$expected_products" | sort -u)"
  # NEW-10b（RC v2.2 r22）：空扫描守卫——行首注解扫描必须识别到至少一个
  # @riverpod/@Riverpod 源，否则期望集合为空、missing/untracked/漏登记
  # 分类全部空转、必然 PASS。拒绝空扫描通过。
  if [ -z "$expected_products" ]; then
    echo "[riverpod-drift] FAIL：期望产出集合为空（未识别到任何 @riverpod/@Riverpod 注解源）——拒绝空扫描通过" >&2
    exit 1
  fi

  # ④c 分类比较（restore 前）
  # c1) missing / ignored / untracked / 漏登记
  while IFS= read -r expect; do
    [ -n "$expect" ] || continue
    if [ ! -f "$expect" ]; then
      echo "[riverpod-drift] missing（@riverpod 源无产物）: $expect"
      drift_count=$((drift_count + 1))
      continue
    fi
    if [ -n "$(git check-ignore --no-index "$expect" 2>/dev/null || true)" ]; then
      echo "[riverpod-drift] ignored（Riverpod 产物必须入库，不应被 .gitignore 排除）: $expect"
      drift_count=$((drift_count + 1))
      continue
    fi
    if [ -z "$(git ls-files "$expect")" ]; then
      echo "[riverpod-drift] untracked（产物存在但未提交入库）: $expect"
      drift_count=$((drift_count + 1))
      continue
    fi
    src="${expect%.g.dart}.dart"
    if ! grep -qF -- "- $src" build.yaml; then
      echo "[riverpod-drift] generate_for 漏登记（产物源不在 build.yaml）: $src"
      drift_count=$((drift_count + 1))
    fi
  done <<< "$expected_products"

  # c2) part owner：已跟踪 Riverpod 产物必须有对应 part 声明（孤儿检测：
  # 手写伪产物 / 生成器改 target 后遗留的孤儿）
  while IFS= read -r f; do
    [ -n "$f" ] || continue
    owner_src="${f%.g.dart}.dart"
    if [ ! -f "$owner_src" ] || \
       ! grep -qF "part '$(basename "$f")';" "$owner_src"; then
      echo "[riverpod-drift] part-owner 孤儿（owner 缺 part 声明）: $f"
      drift_count=$((drift_count + 1))
    fi
  done <<< "$tracked_riverpod"

  # c3) stale：生成器输出 vs 生成前已跟踪内容，逐文件字节比较；
  #     生成前未跟踪、生成后新出现的产物归漏提交。
  while IFS= read -r f; do
    [ -n "$f" ] || continue
    if [ -f "$snapshot_dir/$f" ]; then
      if ! cmp -s "$snapshot_dir/$f" "$f"; then
        echo "[riverpod-drift] stale（生成器改写了已提交内容，需重新提交产物）: $f"
        drift_count=$((drift_count + 1))
      fi
    else
      if [ -z "$(git ls-files "$f")" ]; then
        echo "[riverpod-drift] untracked（生成新产物未提交入库）: $f"
        drift_count=$((drift_count + 1))
      fi
    fi
  done < <(grep -rl '_\$[A-Za-z0-9_]*Hash()' lib --include='*.g.dart' | sort -u)

  rm -rf "$snapshot_dir"

  if [ "$drift_count" -gt 0 ]; then
    echo "[riverpod-drift] FAIL：漂移 $drift_count 处（明细见上；修复方式：" \
      "本地跑 flutter pub run build_runner build 后随代码提交产物，禁止手填 Hash）" >&2
    exit 1
  fi
  echo "[riverpod-drift] PASS：Riverpod 产物与生成器输出一致（snapshot 文件数：${snapshot_count}）"
fi

# build_runner 还会重写已入库的 provider 等生成物；这些文件不是本脚本
# 的职责，且不同 Dart 版本的纯格式变化会让后续格式门禁产生假失败。CI
# cleanroom 仅保留被忽略的 env_*.g.dart，恢复其余已跟踪 Dart 生成物。
# 本地开发不能恢复，以免覆盖开发者未提交的改动。
if [[ -n "${CI:-}" ]]; then
  generated_tracked_dart="$(git diff --name-only -- '*.dart')"
  if [[ -n "$generated_tracked_dart" ]]; then
    while IFS= read -r generated_file; do
      git restore -- "$generated_file"
    done <<< "$generated_tracked_dart"
    generated_count="$(printf '%s\n' "$generated_tracked_dart" | wc -l | tr -d ' ')"
    echo "[ci_gen_env] 已恢复 ${generated_count} 个非 env 已跟踪 Dart 生成物"
  fi
fi

echo "[ci_gen_env] 生成的 env .g.dart："
ls lib/config/*.g.dart 2>/dev/null || echo "[ci_gen_env]（lib/config 下无 .g.dart）"
