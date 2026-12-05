# Journal 客户端合同 / Journal client contract

## 中文

这是默认关闭的普通 C2C 文本试验合同。后端必须先在 PostgreSQL 中预留消息 ID 命名空间，再通过 `/api/v1/app/manifest` 声明：

```json
{"message_contracts":{"journal_c2c_text":1,"instance_id":"deployment-journal-1","message_id_prefix":"j0123abcd_"}}
```

版本必须恰为整数 1，实例 ID 非空且不超过 128 UTF-8 字节，前缀必须为 `j[0-9a-f]{8}_`。缺少、错误类型或未知版本不启用新协议。该对象与既有 manifest 一样，按服务端、账号、编译能力和会话世代隔离，保留到原有缓存协议中；切换账号或服务端会清除内存能力。

`ChatPage._sendTextMessage` 只在创建新的普通 C2C 文本时，把前缀加到 20 字符 Xid 前，得到 30 字符消息 ID。它发生在草稿交接、本地 SQLite 保存和 E2EE 绑定之前。引用、编辑、阅后即焚、群聊和附件不使用此分支。`submitComposerText` 选中的既有待发送消息继续使用原 ID，任何重试、网络重连或 manifest 更新都不得重写已创建的 ID。

后端 ACK 的 `durability=journal_committed` 表示 Journal 可靠接受，不等于 PostgreSQL 已投影或接收端已读。现有 `/api/v1/msg/result` 正向证明可在没有 `conv_seq` 时确认接受；不得把 `journal_seq` / `partition_seq` 填入旧会话游标。旧历史合并和恢复后的游标收敛仍需单独验收。

这项客户端适配不证明加密聊天在 PG 停机时可用。当前加密发送仍要检查设备目录，公钥缓存也有期限；这些安全门没有放宽。完整加密停库自治需要有期限、可撤销、绑定设备世代的目录合同和双端实测。已有非 Journal 待发送 ID 在后端 Journal 模式下会明确拒绝，不能静默改 ID 或退回独立 PG 写入。

验证分层：纯合同测试覆盖严格解析、前缀范围、重试身份与账号/端点隔离；它们不能替代 Flutter 真机/桌面 UI、E2EE 双端、群聊或完整 30 分钟故障验收。后端演练及其具体范围以 Backend/Journal PR 的实测结果为准。

## English

This is an opt-in pilot contract for ordinary C2C text. Backend must first reserve a message-ID namespace in PostgreSQL, then advertise the exact JSON object above through `/api/v1/app/manifest`.

The version must be integer 1, the instance ID nonempty and at most 128 UTF-8 bytes, and the prefix must match `j[0-9a-f]{8}_`. Missing, malformed, or unknown versions do not enable the protocol. The object follows existing manifest cache isolation by server, account, compiled capability set, and session epoch. Switching accounts or endpoints clears the in-memory capability.

Only newly composed ordinary C2C text gets a prefix before its 20-character Xid, yielding a 30-character ID. This happens in `ChatPage._sendTextMessage` before draft handoff, SQLite persistence, and E2EE binding. Quotes, edits, burn messages, groups, and attachments do not use this branch. An existing pending message selected by `submitComposerText` keeps its ID. Retries, reconnects, and manifest changes must never rename an existing message.

An ACK with `durability=journal_committed` establishes durable Journal acceptance, not PG projection or recipient read state. Existing positive `/api/v1/msg/result` proof can establish acceptance without `conv_seq`; never substitute `journal_seq` or `partition_seq` for the legacy conversation cursor. History merging and post-recovery cursor convergence require separate acceptance.

This client adaptation does not prove encrypted-chat availability while PG is down. Encrypted sends still verify the device directory and public-key caches remain time bounded; those safety gates are unchanged. Complete encrypted autonomy needs a bounded, revocable device-generation directory contract and real paired-client validation. Existing pending non-Journal IDs fail explicitly under Backend Journal mode rather than being renamed or independently written through PG.

Pure contract tests cover strict parsing, prefix scope, retry identity, and account/endpoint isolation. They do not replace real Flutter device/desktop UI, paired E2EE, groups, or a complete 30-minute outage acceptance run. Consult the Backend/Journal PRs for measured backend drill scope and results.
