/// 企业托管消息的「真实 Application origin」事实层（FULL-05 / plan-full §3.3、§7）。
///
/// 后端真源：`enterprise_message_origin`（migration 00000140）+ 消息 payload 的
/// 顶层 `origin` 结构（`enterprise_message_logic:origin/3`）。字段与语义逐条对齐：
///
/// | wire 字段            | 语义 |
/// |----------------------|------|
/// | `origin.kind`        | 恒 `enterprise_application`（企业托管固定值）；第三方系统消息为平行新值 `integration_system`（[SystemMessageOrigin]，ADR-05） |
/// | `origin.application_id` | 真实 Application origin（**永不 NULL**；system origin 行则恒无此值） |
/// | `origin.sender_kind` | `application`（应用代发）/ `human`（应用代同组织已映射 Human 发送）/ `system`（系统身份发送，仅 integration_system origin，ADR-05 三值合同） |
/// | `origin.sender_user_id` | 仅 `sender_kind=human` 存在（DB CHECK 强制双痕迹一致） | |
///
/// 三条硬边界（本文件是它们唯一的判定点，UI 不得自行解释）：
///
/// 1. **不得伪装成普通 Human E2EE 消息**：只要 `origin.kind` 是企业托管值，
///    该消息**恒**归类为企业托管、**恒**非 E2EE——即便同时出现 e2ee 载荷
///    （那是不一致状态，[HostedMessageFacts.originContradictsE2ee] 如实标记，
///    而不是把消息降级成「Human 直发的加密消息」）。INV-6：OA-origin 消息
///    永久非 E2EE，Human-Human E2EE 路径不受影响。
/// 2. **「Application 代发」与「Human 直发」可区分**：前者
///    [HostedMessageClass.applicationDelegated]，后者
///    [HostedMessageClass.humanDirect]——两者在枚举层就不同值，任何展示面
///    都必须能区分，且判定只经本文件的纯函数。
/// 3. **失败不伪造**：`origin` 缺失但形态可疑（例如存在 `kind` 却不认识）时
///    归 [HostedMessageClass.enterpriseOriginUnrecognized]，**不**回落成
///    humanDirect（回落等于把企业托管消息洗成普通消息）。
///
/// 纯 Dart（零 Flutter / 零 IO），可被单测直接驱动。
library;

import 'package:imboy/store/model/model_parse_utils.dart';
import 'package:imboy/store/model/workspace_model.dart';

export 'package:imboy/store/model/workspace_model.dart'
    show EntityId, entityIdOf;

/// 企业托管 / 系统消息的 sender 痕迹类型。
///
/// 与后端 `enterprise_message_origin.sender_kind` CHECK 的取值逐字对齐
/// （ADR-05：wire 层三值 `'application' | 'human' | 'system'`；
/// `system` = 第三方系统以自身身份发送）。
enum HostedSenderKind {
  /// 应用直接代发（无 Human sender）。
  application('application'),

  /// 应用代同组织已映射 active Human 发送（名义 sender 是人）。
  human('human'),

  /// 第三方系统以系统身份发送（OA/商城/ERP 等，名义 sender 非人；ADR-05）。
  system('system');

  final String wireName;

  const HostedSenderKind(this.wireName);

  static HostedSenderKind? tryParse(dynamic raw) {
    final String s = raw is String ? raw : raw?.toString() ?? '';
    for (final HostedSenderKind kind in HostedSenderKind.values) {
      if (kind.wireName == s) return kind;
    }
    return null;
  }
}

/// 消息来源分类（UI 区分「Application 代发 / Human 经应用 / System 系统
/// 身份 / Human 直发」的唯一枚举）。
enum HostedMessageClass {
  /// 无企业来源：普通 Human-Human（或 Human-群）消息。
  humanDirect('humanDirect'),

  /// 企业托管 + `sender_kind=application`：**Application 代发**。
  applicationDelegated('applicationDelegated'),

  /// 企业托管 + `sender_kind=human`：应用代已映射 Human 发送。
  humanDelegated('humanDelegated'),

  /// 第三方系统 origin（origin_kind=`integration_system`）：系统以自身身份
  /// 发送（ADR-05）。与 Application 代发在枚举层即不同值——ADR-05 明确
  /// 否决「复用旧 kind 显示应用代发」（不真实）。
  systemOrigin('systemOrigin'),

  /// 存在来源结构但无法识别（形态不符 / kind 不匹配）。
  /// fail-closed：不回落 humanDirect。
  enterpriseOriginUnrecognized('enterpriseOriginUnrecognized');

  final String wireName;

  const HostedMessageClass(this.wireName);

  /// 是否企业托管消息（unrecognized 不是）。
  ///
  /// [HostedMessageClass.systemOrigin] 同样成立：INV-6（企业托管恒非 E2EE）
  /// 对 System 消息同样适用——即便带 e2ee 载荷也不改判为加密消息。
  bool get isEnterpriseHosted =>
      this == HostedMessageClass.applicationDelegated ||
      this == HostedMessageClass.humanDelegated ||
      this == HostedMessageClass.systemOrigin;
}

/// 企业托管消息的 Application origin（payload 顶层 `origin` 的结构化形态）。
class EnterpriseMessageOrigin {
  const EnterpriseMessageOrigin({
    required this.kind,
    required this.applicationId,
    required this.senderKind,
    this.senderUserId = '',
    this.rawSenderKind = '',
  });

  /// 企业托管 origin 的固定 kind 值（与后端 `?ORIGIN_KIND` 同源）。
  static const String wireKind = 'enterprise_application';

  final String kind;
  final EntityId applicationId;
  final HostedSenderKind senderKind;

  /// 仅 `sender_kind=human` 有值（企业托管 Human 痕迹）。
  final EntityId senderUserId;

  /// 服务端原样下发的 `sender_kind` 字面量（未识别时为未知值）。
  ///
  /// 保留原值是为了让 [senderKindKnown] 成为**真判定**而不是枚举自证。
  final String rawSenderKind;

  /// 形态是否自洽：kind 匹配 + application_id 非空 + human 必带 sender_user_id
  /// + sender_kind 在枚举内且与本 origin 类匹配。
  ///
  /// 与 migration 00000140 的 `ck_emo_human_sender`
  /// （`(sender_kind='human') = (sender_user_id IS NOT NULL)`）同语义；
  /// 并镜像 ADR-05 的 CHECK 形状：`sender_kind='system'` 只属于
  /// [SystemMessageOrigin]（integration_system）origin——旧 kind 载 system
  /// sender 是矛盾形态（ADR-05 明确否决的混合形态），如实标 false。
  bool get isWellFormed =>
      kind == wireKind &&
      applicationId.isNotEmpty &&
      senderKindKnown &&
      senderKind != HostedSenderKind.system &&
      (senderKind != HostedSenderKind.human || senderUserId.isNotEmpty);

  /// 服务端 `sender_kind` 是否落在枚举内（未知 → false，展示层提示形态异常）。
  bool get senderKindKnown => HostedSenderKind.tryParse(rawSenderKind) != null;

  /// 从 payload 的 `origin` 值解析；不是企业托管 origin 时返回 null。
  ///
  /// 「存在 kind 但不等于企业托管值」→ 返回 null，由调用方经
  /// [resolveHostedMessageFacts] 归入 unrecognized（不静默当普通消息）。
  static EnterpriseMessageOrigin? tryParse(dynamic raw) {
    final Map<String, dynamic>? map = _asMap(raw);
    if (map == null) return null;
    final String kind = parseModelString(map['kind']);
    if (kind != wireKind) return null;
    final String rawSenderKind = parseModelString(map['sender_kind']);
    final HostedSenderKind? senderKind = HostedSenderKind.tryParse(
      rawSenderKind,
    );
    return EnterpriseMessageOrigin(
      kind: kind,
      applicationId: entityIdOf(map['application_id']),
      // 未知 sender_kind 归 application（后端 `sender_kind_atom/1` 同款兜底）；
      // 是否自洽由 isWellFormed / senderKindKnown 另行如实表达。
      senderKind: senderKind ?? HostedSenderKind.application,
      senderUserId: entityIdOf(map['sender_user_id']),
      rawSenderKind: rawSenderKind,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
    'kind': kind,
    'application_id': applicationId,
    'sender_kind': senderKind.wireName,
    if (senderUserId.isNotEmpty) 'sender_user_id': senderUserId,
  };
}

/// 第三方系统消息的 origin（ADR-05 新平行 origin）。
///
/// ADR-05（DECISIONS.md FROZEN）：`origin_kind` 新值 `'integration_system'`，
/// 该行 origin_application_id **恒 NULL**——System 消息不是企业托管
/// Application origin，是平行新 origin；`sender_kind='system'`（名义 sender
/// 是认证后的来源系统）。展示名取系统侧受控配置（注册时登记，调用方不可
/// 逐请求伪造，PRD §3.6）。
///
/// 与 [EnterpriseMessageOrigin] 的分工：两者 kind 集合互斥
/// （`enterprise_application` vs [systemWireKind]），解析互不干扰；
/// 「存在 kind 但两者都不匹配」由 [resolveHostedMessageFacts] 归
/// unrecognized（fail-closed，零回落）。
///
/// **合同待冻结注记**：wire 字面量 `'integration_system'` 与 origin 载荷的
/// `integration_system_id` / `system_display_name` 字段名为 ADR-05 语义下的
/// 候选字面量（对齐 negative-fixtures #17 DB 断言列名），最终以 BE08 合同
/// 冻结为准（contract-delta 候选，INT02 兜底）；故本类只做**入站解析**，
/// 不提供 toJson（不把未冻结字段名固化为出站合同）。
class SystemMessageOrigin {
  const SystemMessageOrigin({
    required this.kind,
    required this.systemId,
    required this.senderKind,
    this.senderUserId = '',
    this.systemDisplayName = '',
    this.rawSenderKind = '',
  });

  /// 第三方系统 origin 的 kind 字面量（ADR-05：origin_kind 新值；
  /// 最终字面量以 BE08 合同冻结为准）。
  static const String systemWireKind = 'integration_system';

  final String kind;

  /// 来源系统 id（ADR-05：origin_application_id 恒 NULL，系统以自身 id 归属）。
  final EntityId systemId;

  final HostedSenderKind senderKind;

  /// 仅 `sender_kind=human`（系统代映射 Human，BE07 是否允许待冻结）有值。
  final EntityId senderUserId;

  /// 系统侧受控展示名（服务端注册配置下发；空 = 未下发，UI 回落纯徽标）。
  final String systemDisplayName;

  /// 服务端原样下发的 `sender_kind` 字面量（未识别时保留原值供真判定）。
  final String rawSenderKind;

  /// 服务端 `sender_kind` 是否落在枚举内（未知 → false，展示层提示形态异常）。
  bool get senderKindKnown => HostedSenderKind.tryParse(rawSenderKind) != null;

  /// 形态是否自洽：kind 匹配 + system_id 非空 + sender_kind 在枚举内且与
  /// 本 origin 类匹配（`system`，或待冻结的 `human` + sender_user_id 双痕迹）。
  ///
  /// 与后端 BE08 新 CHECK 同语义（候选形状）：system origin 不接受
  /// `sender_kind='application'`（那是 enterprise_application origin 的痕迹，
  /// 出现在 system origin 上=形态矛盾）。
  bool get isWellFormed =>
      kind == systemWireKind &&
      systemId.isNotEmpty &&
      senderKindKnown &&
      senderKind != HostedSenderKind.application &&
      (senderKind != HostedSenderKind.human || senderUserId.isNotEmpty);

  /// 从 payload 的 `origin` 值解析；不是第三方系统 origin 时返回 null。
  ///
  /// 「存在 kind 但不等于 [systemWireKind]」→ 返回 null（由调用方按各自
  /// 分派处理）；kind 匹配但字段残缺时仍返回实例，形态问题由
  /// [isWellFormed] 如实表达（与 [EnterpriseMessageOrigin.tryParse] 同纪律）。
  static SystemMessageOrigin? tryParse(dynamic raw) {
    final Map<String, dynamic>? map = _asMap(raw);
    if (map == null) return null;
    final String kind = parseModelString(map['kind']);
    if (kind != systemWireKind) return null;
    final String rawSenderKind = parseModelString(map['sender_kind']);
    final HostedSenderKind? senderKind = HostedSenderKind.tryParse(
      rawSenderKind,
    );
    return SystemMessageOrigin(
      kind: kind,
      systemId: entityIdOf(map['integration_system_id']),
      // 未知 sender_kind 兜底为 system（本 origin 类的规范痕迹），是否自洽
      // 由 isWellFormed / senderKindKnown 另行如实表达——与
      // EnterpriseMessageOrigin 的 application 兜底同款纪律。
      senderKind: senderKind ?? HostedSenderKind.system,
      senderUserId: entityIdOf(map['sender_user_id']),
      systemDisplayName: parseModelString(map['system_display_name']),
      rawSenderKind: rawSenderKind,
    );
  }
}

/// 消息来源事实（UI 唯一数据源）。
class HostedMessageFacts {
  const HostedMessageFacts({
    required this.messageClass,
    required this.hasE2eePayload,
    required this.originContradictsE2ee,
    this.origin,
    this.systemOrigin,
    this.senderDisplayName = '',
  });

  final HostedMessageClass messageClass;

  /// 消息是否带 e2ee 载荷（Human-Human E2EE 路径的正常形态）。
  final bool hasE2eePayload;

  /// **不一致标记**：企业托管 origin 与 e2ee 载荷同时存在。
  ///
  /// 真值时仍按企业托管（非 E2EE）展示——不因载荷存在就改判成加密消息；
  /// UI 用 [HostedMessageFacts.needsDualTraceWarning] 提示，不静默吞掉。
  final bool originContradictsE2ee;

  final EnterpriseMessageOrigin? origin;

  /// 第三方系统 origin（ADR-05；与 [origin] 互斥——system origin 行
  /// origin_application_id 恒 NULL，两条解析路径按 kind 分派互不干扰）。
  final SystemMessageOrigin? systemOrigin;

  /// 消息主视图的 sender 展示名（Human 代发时为该 Human 显示名）。
  final String senderDisplayName;

  bool get isEnterpriseHosted => messageClass.isEnterpriseHosted;

  /// 是否「Application 代发」（应用直接代发，无 Human sender 名义）。
  bool get isApplicationDelegated =>
      messageClass == HostedMessageClass.applicationDelegated;

  /// 是否「Human 经应用发送」（名义 sender 是已映射 Human）。
  bool get isHumanDelegated =>
      messageClass == HostedMessageClass.humanDelegated;

  /// 是否普通 Human 直发（非企业托管）。
  bool get isHumanDirect => messageClass == HostedMessageClass.humanDirect;

  /// 是否第三方系统 origin 消息（System 徽标语义；ADR-05：**不是**
  /// Application 代发，任何展示面不得用「应用代发」暗示 System 消息）。
  bool get isSystemOrigin => messageClass == HostedMessageClass.systemOrigin;

  /// system origin 形态是否自洽（非 system origin 恒 false）。
  bool get isSystemOriginWellFormed => systemOrigin?.isWellFormed ?? false;

  /// 是否需要在气泡上展示企业托管徽标行（Application 代发 / 人工经应用 /
  /// System 系统徽标；装饰层以此为「是否包事实行」的门）。
  bool get showsDelegationBadge => isEnterpriseHosted;

  /// 是否展示「系统通知」徽标（ADR-05：System 徽标 ≠ 应用代发徽标）。
  ///
  /// 仅形态**自洽**的 system origin 展示；形态矛盾（缺 system_id /
  /// sender 冲突）不显示徽标，走 [needsOriginWarning] 如实告警
  /// （对齐 enterprise_application 形态纪律）。
  bool get showsSystemSenderBadge => isSystemOrigin && isSystemOriginWellFormed;

  /// **非 E2EE 事实**：企业托管消息恒真；否则等于「没有 e2ee 载荷」。
  ///
  /// 企业托管分支**先于** e2ee 判断——这是 INV-6 的落点，不是疏漏。
  bool get isNonE2ee => isEnterpriseHosted || !hasE2eePayload;

  /// 是否需要在气泡上展示「非 E2EE」标记。
  ///
  /// 覆盖企业托管（恒非 E2EE）与来源不可识别（形态可疑、不得暗示已加密）。
  bool get showsNoE2eeMarker => isEnterpriseHosted || needsOriginWarning;

  /// 是否应提示来源信息异常（形态不符 / 双痕迹冲突）。
  bool get needsOriginWarning =>
      originContradictsE2ee ||
      messageClass == HostedMessageClass.enterpriseOriginUnrecognized ||
      (origin != null && !origin!.isWellFormed) ||
      (systemOrigin != null && !systemOrigin!.isWellFormed);

  /// 审计/详情面的事实行（i18n 渲染所需的分类，不含文案）。
  HostedAuditFacts get audit => HostedAuditFacts(
    messageClass: messageClass,
    applicationId: origin?.applicationId ?? '',
    senderKind: origin?.senderKind ?? systemOrigin?.senderKind,
    senderUserId: origin?.senderUserId ?? systemOrigin?.senderUserId ?? '',
    senderDisplayName: senderDisplayName,
    systemId: systemOrigin?.systemId ?? '',
    systemDisplayName: systemOrigin?.systemDisplayName ?? '',
    isNonE2ee: isNonE2ee,
    hasE2eePayload: hasE2eePayload,
    originContradictsE2ee: originContradictsE2ee,
    originWellFormed:
        origin?.isWellFormed ?? systemOrigin?.isWellFormed ?? false,
  );
}

/// 审计/详情面的结构化事实（文案由 i18n 层渲染，本对象不做文案）。
class HostedAuditFacts {
  const HostedAuditFacts({
    required this.messageClass,
    required this.applicationId,
    required this.senderKind,
    required this.senderUserId,
    required this.senderDisplayName,
    required this.systemId,
    required this.systemDisplayName,
    required this.isNonE2ee,
    required this.hasE2eePayload,
    required this.originContradictsE2ee,
    required this.originWellFormed,
  });

  final HostedMessageClass messageClass;
  final EntityId applicationId;
  final HostedSenderKind? senderKind;
  final EntityId senderUserId;
  final String senderDisplayName;

  /// 第三方系统 origin 的系统 id（非 system origin 时为空；ADR-05）。
  final EntityId systemId;

  /// 系统侧受控展示名（服务端注册配置；非 system origin / 未下发时为空）。
  final String systemDisplayName;

  final bool isNonE2ee;
  final bool hasE2eePayload;
  final bool originContradictsE2ee;
  final bool originWellFormed;

  /// 审计面**必须**保留的事实键集合（测试以集合相等钉死，防止 UI 侧悄悄丢字段）。
  ///
  /// FL04（ADR-05）新增 `system_id` / `system_display_name` 两键（system origin
  /// 的可追溯事实）；既有 8 键不动。
  Map<String, Object?> get traceableFields => <String, Object?>{
    'message_class': messageClass.wireName,
    'application_id': applicationId,
    'sender_kind': senderKind?.wireName ?? '',
    'sender_user_id': senderUserId,
    'system_id': systemId,
    'system_display_name': systemDisplayName,
    'non_e2ee': isNonE2ee,
    'has_e2ee_payload': hasE2eePayload,
    'origin_contradicts_e2ee': originContradictsE2ee,
    'origin_well_formed': originWellFormed,
  };
}

/// **唯一判定入口**：把消息的 payload / e2ee 载荷解析成展示事实。
///
/// [payload] 为消息 payload（Map 或 JSON 字符串；非 Map 时按「无来源」处理，
/// 与解密失败/密文形态一致——密文形态下不可能读出 origin）。
/// [e2ee] 为消息的 e2ee 载荷（存在即视为带加密载荷）。
HostedMessageFacts resolveHostedMessageFacts({
  dynamic payload,
  Map<String, dynamic>? e2ee,
  String senderDisplayName = '',
}) {
  final bool hasE2ee = e2ee != null && e2ee.isNotEmpty;
  final Map<String, dynamic>? map = _asMap(payload);
  final dynamic rawOrigin = map?['origin'];

  // 第三方系统 origin（ADR-05）先行分派：kind='integration_system' 与
  // enterprise_application 集合互斥，两条解析互不干扰。INV-6 对 System
  // 消息同样成立——带 e2ee 载荷也只如实标记不一致，不改判消息分类。
  final SystemMessageOrigin? systemOrigin = SystemMessageOrigin.tryParse(
    rawOrigin,
  );
  if (systemOrigin != null) {
    return HostedMessageFacts(
      messageClass: HostedMessageClass.systemOrigin,
      hasE2eePayload: hasE2ee,
      originContradictsE2ee: hasE2ee,
      systemOrigin: systemOrigin,
      senderDisplayName: senderDisplayName,
    );
  }

  final EnterpriseMessageOrigin? origin = EnterpriseMessageOrigin.tryParse(
    rawOrigin,
  );

  // 存在 origin 结构，但既不是第三方系统 origin、也不是企业托管 origin
  // （无 kind 字段 → 视为无来源；有 kind 却不匹配 → 不可识别，fail-closed）。
  if (origin == null) {
    final bool suspicious =
        rawOrigin != null &&
        _asMap(rawOrigin) != null &&
        _asMap(rawOrigin)!.containsKey('kind');
    return HostedMessageFacts(
      messageClass: suspicious
          ? HostedMessageClass.enterpriseOriginUnrecognized
          : HostedMessageClass.humanDirect,
      hasE2eePayload: hasE2ee,
      originContradictsE2ee: false,
      senderDisplayName: senderDisplayName,
    );
  }

  // ADR-05 否决的混合形态：旧 kind（enterprise_application）载 system sender
  // （System 消息的 origin_kind 恒为 integration_system）。这是矛盾形态，
  // fail-closed 归 unrecognized——不显示任何代发徽标，不冒充任何真实身份。
  if (origin.senderKind == HostedSenderKind.system) {
    return HostedMessageFacts(
      messageClass: HostedMessageClass.enterpriseOriginUnrecognized,
      hasE2eePayload: hasE2ee,
      originContradictsE2ee: hasE2ee,
      origin: origin,
      senderDisplayName: senderDisplayName,
    );
  }

  return HostedMessageFacts(
    messageClass: origin.senderKind == HostedSenderKind.human
        ? HostedMessageClass.humanDelegated
        : HostedMessageClass.applicationDelegated,
    hasE2eePayload: hasE2ee,
    // 企业托管 origin + e2ee 载荷 → 真（不因此改判消息分类）。
    originContradictsE2ee: hasE2ee,
    origin: origin,
    senderDisplayName: senderDisplayName,
  );
}

/// payload 承载形态归一（Map / JSON 字符串 → Map；其余 → null）。
Map<String, dynamic>? _asMap(dynamic raw) {
  if (raw is Map<String, dynamic>) return raw;
  if (raw is Map) return Map<String, dynamic>.from(raw);
  return parseModelJsonMap(raw);
}
