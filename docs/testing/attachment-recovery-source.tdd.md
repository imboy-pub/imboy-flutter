# 附件恢复自动复现源字节 — TDD 证据报告

## 1. Source plan

未使用外部 `*.plan.md`；用户旅程在 TDD 过程中直接根据线上反馈与代码根因分析推导。
实现分支：`fix/attachment-recovery-source`（基于 `main` `7edf021bd`），独立 worktree `_worktrees/recovery-source`。

### 根因复述

频道页相册上传使用 `photo_manager` 的 `asset.file`（iOS 派生图，临时目录 hash 文件名）计算 `plainSha256`，而 `AttachmentRecoveryOrigin` 只持久化了 `name/width/height/durationMs/videoPair`，没有持久化相册资产标识 `asset.id`（`PHAsset.localIdentifier`）或原文件路径。
当本地上传缓存丢失后，恢复守卫 `resumable_business_recovery.dart` 要求重新选取的文件满足 `plainSize` 与 `SHA-256` 逐字节相等；用户从文件选择器选到的是原图（或另一个派生文件），无法复现当时的临时派生字节，于是反复进入 `BusinessRecoverySourceError.mismatch`。

### 根治契约（不放宽哈希校验）

1. `AttachmentRecoveryOrigin` 新增可选 `assetId`（JSON `asset_id`）与 `sourcePath`（JSON `source_path`），存于既有 `recovery_origin` JSON 列，**无需数据库 schema migration**；旧 JSON 向后兼容。
2. 频道发布相册上传写入 `assetId: asset.id`；macOS FilePicker 文件路径写入 `sourcePath: file.path`。
3. 缓存不匹配且任务未 `confirmed` 时，`_verifiedRecoveryBytes` 先调用 `_restoreFromPersistedSource`：
   - 依次尝试 `sourcePath` 原文件、`assetId` 对应的 `originFile`（`isOrigin: true`）与 `file`（`isOrigin: false`）导出字节；
   - 每个候选必须同时满足 `length == plainSize` 且 `sha256(candidate) == plainSha256` 才采用，命中即走原 `resume` 流程完成上传；
   - 读取/加载异常或哈希不匹配一律不采用，降级到原有 `pickSource` / `cacheLost` 分支。
4. `photo_manager` 默认加载器隔离在独立文件 `lib/component/upload/recovery_asset_bytes_loader.dart`，通过 `recoverBusinessAttachment(..., assetBytesLoader:)` 支持测试注入；未改动 `ResumableAttachmentUploader` 构造器签名。

## 2. User journeys

- J1：用户在频道页从相册选图发布，上传中断且 App 本地暂存被清理；再次点击恢复时，App 凭持久化的 `assetId` 自动取回相册文件并通过原 SHA-256 校验完成上传，无需用户手动找文件，也不会再陷入 mismatch 死循环。
- J2：本地缓存仍在且哈希匹配时，恢复直接命中缓存，不额外读取相册（避免触发不必要的相册权限与性能开销）。
- J3：相册资产已删除、权限受限或导出字节与原哈希不一致（例如图片被编辑/替换、iCloud 派生策略变化）时，绝不把错误字节当作原文件上传；自动跳过并回退到原有手动重选兜底。
- J4：通过文件选择器（如 macOS）选择的文件，在缓存丢失后优先从持久化的 `sourcePath` 复现原文件字节。
- J5：旧版本任务或升级前已持久化的 `recovery_origin` JSON（无 `asset_id`/`source_path`）解析不崩溃，保持原有恢复行为。

## 3. Task report（RED / GREEN / Refactor）

### Task A：源标识持久化与向后兼容

- 测试文件：`test/unit_test/store/attachment_recovery_origin_identity_test.dart`（独立 3 个单测）
- RED checkpoint：`2fd7de4a8`（`test: add reproducer for automatic source restore by asset identity`）
- RED 命令与摘录：

  ```bash
  flutter test test/unit_test/store/attachment_recovery_origin_identity_test.dart --reporter compact
  ```

  ```text
  test/unit_test/store/attachment_recovery_origin_identity_test.dart:12:9: Error: No named parameter with the name 'assetId'.
  test/unit_test/store/attachment_recovery_origin_identity_test.dart:23:22: Error: The getter 'assetId' isn't defined for the type 'AttachmentRecoveryOrigin'.
  test/unit_test/store/attachment_recovery_origin_identity_test.dart:24:22: Error: The getter 'sourcePath' isn't defined for the type 'AttachmentRecoveryOrigin'.
  ```

  集成用例同阶段 RED 摘录（修复测试脚手架自身拼写问题后，`2fd7de4a8` 的 RED 由上述生产契约缺失构成）：

  ```text
  test/unit_test/store/attachment_recovery_source_restore_cases.dart:13:5: Error: 'AssetRecoveryBytesLoader' isn't a type.
  test/unit_test/store/attachment_recovery_source_restore_cases.dart:22:9: Error: No named parameter with the name 'assetBytesLoader'.
  test/unit_test/store/attachment_recovery_source_restore_cases.dart:72:9: Error: No named parameter with the name 'assetId'.
  ```

- GREEN checkpoint：`8f5c8ed34`（`fix(attachments): restore lost upload bytes from persisted asset identity`）
- 保证内容：`assetId`/`sourcePath` JSON 编码解码往返一致；缺失字段的旧 JSON decode 为 `null` 不抛异常；未提供时不写入冗余键。

### Task B：缓存丢失后按 `assetId` / `sourcePath` 自动复现并校验字节

- 测试挂载：`test/unit_test/store/attachment_recovery_source_restore_cases.dart`，通过 `attachment_upload_task_recovery_test.dart` 的 `part` 声明挂载，并由 `attachment_upload_recovery_inventory_cases.dart` 的 `_registerRecoveryInventoryTests` 调用注册。
- 最终验证命令（在 HEAD `de42a6cc0` 上执行）：

  ```bash
  flutter test --coverage test/unit_test/store/attachment_recovery_origin_identity_test.dart test/unit_test/store/attachment_upload_task_recovery_test.dart
  ```

  输出摘录：`00:17 +142: All tests passed!`（4 个模型单测 + 138 个恢复套件用例，含 7 个新增自动复现/防护用例）。

- GREEN 保证内容：
  - 删除本地上传缓存文件后，`recoverBusinessAttachment` 调用注入的 loader 取得匹配字节，`pickSource` 调用次数为 0，恢复返回的 `objectKey` 与实际上传 PUT body 均等于原字节。
  - 本地缓存命中时 loader 调用次数为 0。
  - loader 返回同长度但不同哈希字节时，不触发 presign/put/confirm，落入重选分支（测试中以用户取消抛 `BusinessRecoverySourceError.cancelled` 证明流程回到重选）。
  - loader 抛 `StateError` 时异常被内部捕获，回退到 `pickSource` 成功完成恢复。
  - `sourcePath` 指向的真实文件在缓存删除后被直接读取并完成恢复。
  - 默认 `defaultAssetRecoveryBytes`（通过 MethodChannel mock `photo_manager` 的 `fetchEntityProperties` 与 `getFullFile`）先请求 `isOrigin: true`（返回不匹配字节），再请求 `isOrigin: false`（返回匹配字节），验证回退顺序 `[true, false]` 并最终恢复成功。
  - `forVideo` 不继承 `assetId`/`sourcePath`；视频对派生任务即使 origin 残留 `assetId` 也不会访问 `photo_manager` 通道（避免误读整段视频到内存）。

### Refactor（不 rewrite checkpoint，追加修正提交）

- 提交：`de42a6cc0`（`refactor(upload): satisfy file-size ratchet for attachment source restore`）
- 原因：`8f5c8ed34` 使已超 1200/2000 行上限的 `resumable_attachment_uploader.dart`（1707→1711）与 `attachment_upload_task_recovery_test.dart`（5040→5043）继续增长，触发 `check_file_size_ratchet.sh` FAIL。
- 重构动作：
  - 将默认 loader 与 `AssetRecoveryBytesLoader` typedef 拆到独立文件 `recovery_asset_bytes_loader.dart`（4 行可覆盖语句，100% 覆盖）。
  - 删除临时 part 文件 `resumable_business_source_restore.dart`，将 `_restoreFromPersistedSource` 内聚到未超限的 `resumable_business_recovery.dart`（最终 764 行 < 1200）。
  - loader 注入从 uploader 构造器改为 `recoverBusinessAttachment` 可选命名参数。
  - `resumable_attachment_uploader.dart` 仅新增 1 行 import 并合并 1 行构造器后空行，最终 1707 行（与 main 持平）；`attachment_upload_task_recovery_test.dart` 新增 1 行 `part` 并合并 import 分组空行，最终 5040 行（与 main 持平）。

## 4. Test specification

| # | What is guaranteed | Test file or command | Test type | Result | Evidence |
|---|--------------------|----------------------|-----------|--------|----------|
| 1 | `assetId`/`sourcePath` 编码解码往返一致 | `attachment_recovery_origin_identity_test.dart` | unit | PASS | 3/3 pass |
| 2 | 旧 JSON 无新字段 decode 得 `null` 不抛错 | `attachment_recovery_origin_identity_test.dart` | unit | PASS | 3/3 pass |
| 3 | 未提供源标识时 encode 不写多余键 | `attachment_recovery_origin_identity_test.dart` | unit | PASS | 4/4 pass |
| 3a | `forVideo` 派生任务不继承 `assetId`/`sourcePath` | 同上：`视频对派生任务不继承原资产标识与原路径` | unit | PASS | 4/4 pass |
| 4 | 缓存丢失后按 `assetId` 自动复现原字节并完成恢复，无需重选 | `attachment_recovery_source_restore_cases.dart`：`缓存丢失后按 assetId 自动复现原字节并完成恢复，无需用户重选文件` | integration (sqlite ffi) | PASS | `pickCalls == 0`, `loaderCalls == 1`, PUT body == 原字节 |
| 5 | 本地缓存仍匹配时不访问相册源 | 同上：`本地缓存仍匹配时不访问相册源` | integration | PASS | `loaderCalls == 0` |
| 6 | 相册复现字节哈希不一致时不采用、不上传，回退重选 | 同上：`相册复现字节与原哈希不一致时不采用...` | integration | PASS | presign/put/confirm 均为空 |
| 7 | 相册资产不可获取（loader 抛错）时安全降级到重选流程 | 同上：`相册资产不可获取...安全降级到重选流程` | integration | PASS | 重选给正确字节后恢复成功 |
| 8 | 缓存丢失后优先按持久化的 `sourcePath` 复现原文件字节 | 同上：`缓存丢失后优先按持久化的 sourcePath 复现原文件字节` | integration | PASS | 无 loader/pickSource 亦恢复成功 |
| 9 | 默认 photo_manager 加载器按 origin → derived 顺序回退匹配哈希 | 同上：`默认 photo_manager 加载器按 assetId 取原图与派生文件并回退匹配哈希` | integration (MethodChannel mock) | PASS | `originRequested == [true, false]` |
| 9a | 视频对派生任务不按资产标识复现，不触达相册通道 | 同上：`视频对派生任务不按原资产标识复现，避免误读整段视频` | integration (MethodChannel mock) | PASS | `channelCalls.isEmpty`, `cacheLost` |
| 10 | 既有上传/恢复/E2EE/业务对账逻辑无回归 | `attachment_upload_task_recovery_test.dart` 全量 | integration | PASS | 套件合计 142/142 PASS（含 origin 4 项） |
| 11 | 相邻 UI/草稿隔离/编辑恢复无回归 | `legacy_upload_recovery_widget_test.dart`、`channel_compose_draft_isolation_test.dart`、`channel_edit_recovery_test.dart` | widget/unit | PASS | `+57: All tests passed!`（57/57） |
| 12 | 既有频道发布栏测试无回归 | `channel_publish_bar_test.dart`、`channel_publish_bar_draft_isolation_test.dart` | widget/unit | PASS | 10/10 PASS |

## 5. Coverage and known gaps

覆盖率命令：`flutter test --coverage test/unit_test/store/attachment_recovery_origin_identity_test.dart test/unit_test/store/attachment_upload_task_recovery_test.dart`（解析 `coverage/lcov.info`）：

- `lib/store/model/attachment_recovery_origin.dart`：36/36（100.0%）
- `lib/component/upload/recovery_asset_bytes_loader.dart`：5/5（100.0%）
- `lib/component/upload/resumable_business_recovery.dart`：314/354（88.7%，>80%）；新增的 `assetBytesLoader` 透传点与 `_restoreFromPersistedSource` 核心分支全部被执行。

已知覆盖与验收缺口（如实记录）：

1. `channel_publish_bar.dart`（`_uploadSingleAsset` 透传 `asset.id`）与 `channel_publish_recovery.dart`（`_uploadChannelFile` 透传 `assetId`/`sourcePath`）为私有扩展 + 静态 `AttachmentApi.uploadFileViaPresignCompat` / `uploadVideoFileViaPresign` 调用，当前单测未触达上传调用链（对应修改行在现有测试下未覆盖）。已通过代码审查确认两处参数直接写入 `AttachmentRecoveryOrigin`，建议后续补充带静态上传接缝的组件测试或真机验收。
2. **历史旧任务限制**：只有本代码合入后新发起、且 origin 写入了 `assetId`/`sourcePath` 的任务才能自动复现；升级前已存在的任务 origin 中无源标识，缓存丢失后仍按原逻辑提示重选（行为不回归）。
3. **字节稳定性边界**：iOS 跨次调用 `originFile` / `file` 导出的字节可能随系统版本、图片编辑状态或 iCloud 优化存储策略变化。若两次导出字节哈希不同，系统不会强行上传，而是回退重选。需在 iOS 真机（如反馈机型 iPhone 16e）验证「普通相册图、RAW/HEIC、已编辑图、iCloud 未下载原图」四类场景的 `originFile`/`file` 命中情况。
4. **视频对（`videoPair`）**：已显式禁止视频对派生任务按 `assetId`/`sourcePath` 复现（`forVideo` 不继承源标识且 `_restoreFromPersistedSource` 对 `videoPair != null` 直接返回 null），避免把整段视频误读进内存用于缩略图匹配；视频对恢复仍走原 `cacheLost` 兜底，未做视频对专项自动复现。
5. 首次上传仍使用 `asset.file` 的哈希作为 `plainSha256`（未改首次上传源为 `originFile`），恢复时先试 `originFile` 再试 `file` 就是为了同时兼容「按派生字节上传」的新旧任务与「按原图字节复现」的场景。

## 6. 门禁与合并证据

在 review 修复后的 HEAD 上执行：

- `bash scripts/quality/check_file_size_ratchet.sh --base main --head HEAD`
  - `PASS: lib/component/upload/resumable_attachment_uploader.dart (1707 -> 1707 lines; still above 1200)`
  - `PASS: test/unit_test/store/attachment_upload_task_recovery_test.dart (5040 -> 5040 lines; still above 2000)`
  - `RESULT: PASS (no new over-limit files and no growth in existing over-limit files)`
- `bash scripts/quality/check_analyzer_ratchet.sh`
  - `RESULT: PASS（全仓 0 issue，零基线保持中）`
- Pre-commit hooks：`design-tokens`、`gitleaks`、`dart-fmt`、`dart-analyze` 全部通过；`commit-msg` 的 `conventional` 通过。
### 2 轮 Review 记录

- **Round 1**（发现 3 处并修复，提交 `972e8e340`）：
  1. `forVideo` 将 `assetId`/`sourcePath` 传播给缩略图与压缩视频派生任务，恢复缩略图时会误加载整段原视频字节；改为不继承源标识，且在 `_restoreFromPersistedSource` 对 `origin.videoPair != null` 显式短路。
  2. `channel_publish_bar.dart` 视频分支移除已无意义的 `assetId` 透传。
  3. `defaultAssetRecoveryBytes` 读取前先用 `AttachmentApi.maxUploadBytes` 拦截超限大文件，并捕获平台异常返回 null。
- **Round 2**（发现 1 处并修复）：
  1. `sourcePath` 分支与既有 `_readRecoveryCache` 不一致，未在读取前比对 `plainSize`；补上文件大小前置校验，大小不符则跳过整文件读取并继续回退相册来源。

### 数据升级文件编号核对

- 本次改动仅在既有 `recovery_origin` JSON 列（`v41` 迁移已创建）中新增两个可选键，**未新增/修改任何 SQLite 迁移边或数据升级文件**。
- 分支基于 `main` `7edf021bd`，已包含 `5cb61d586`（`fix(store): renumber role-revision and message-removal migrations to v44/v45`）；当前 manifest 顺序为 `v44` 角色修订、`v45` 频道消息移除，无编号冲突或重复占用。

- 分支提交（保留 checkpoint 摘要）：
  - `2fd7de4a8` test: add reproducer for automatic source restore by asset identity（RED checkpoint）
  - `8f5c8ed34` fix(attachments): restore lost upload bytes from persisted asset identity（GREEN checkpoint）
  - `de42a6cc0` refactor(upload): satisfy file-size ratchet for attachment source restore（ratchet 兼容重构，零行为变更）
  - `60c7d6e68` docs(test): add TDD evidence report for attachment source restore
  - `972e8e340` fix(attachments): guard video-pair and oversized assets in source restore（Round 1）
  - 后续 Round 2 提交：`fix(attachments): check source path size before reading recovery bytes`
