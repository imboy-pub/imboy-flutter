import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

import 'package:imboy/config/const.dart';
import 'package:dio/dio.dart';
import 'package:imboy/component/http/channel_id_response_decoder.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/component/http/http_response.dart';
import 'package:imboy/service/creation_receipt/creation_intent_store.dart'
    show dispatchSavedRequest, PendingRequestConflict;
import 'package:imboy/service/account_preferences.dart';
import 'package:imboy/service/group_peer_leave.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/store/model/channel_decimal_id.dart';
import 'package:imboy/component/ui/app_loading.dart';

/// GroupMember API 失败（透传服务端 envelope code 与消息）。
class GroupMemberApiException implements Exception {
  final int code;
  final String message;

  final Map<String, String> rejectedMembers;

  const GroupMemberApiException(
    this.code,
    this.message, {
    this.rejectedMembers = const {},
  });

  @override
  String toString() =>
      message.isEmpty ? 'GroupMemberApiException($code)' : message;
}

class GroupMemberApi extends HttpClient {
  /// Null means Ra verified that this notice is superseded.
  Future<String?> peerLeaveVersion({
    required String noticeId,
    required String gid,
    required String actor,
    required String epoch,
    required String version,
  }) async {
    final resp = await get(
      API.groupMemberLeave,
      queryParameters: {
        'notice_id': noticeId,
        'gid': gid,
        'leave_uid': actor,
        'leave_epoch': epoch,
        'leave_version': version,
      },
    );
    if (resp.code != 0) throw GroupMemberApiException(resp.code, resp.msg);
    final body = resp.payload;
    if (body is Map && body['current'] == false) return null;
    if (body is Map && body['current'] == true) {
      final value = body['journal_member_version'];
      if (value is String && RegExp(r'^[1-9][0-9]*$').hasMatch(value)) {
        return value;
      }
    }
    throw const FormatException('Invalid peer leave status');
  }

  Future<Map<String, dynamic>?> page({
    required String gid,
    int page = 1,
    int size = 10,
    bool strict = false,
  }) async {
    final owner = AccountPreferences.capture();
    IMBoyHttpResponse resp = await get(
      API.groupMemberPage,
      options: Options(
        responseDecoder: channelIdResponseDecoder(
          ChannelResponseShape.groupMember,
        ),
      ),
      queryParameters: {'gid': gid, 'page': page, 'size': size},
    );

    // debugPrint("GroupMemberApi/page resp: ${resp.payload.toString()}");
    if (!resp.ok) {
      if (strict) {
        throw GroupMemberApiException(resp.code, resp.msg);
      }
      return null;
    }
    final payload = resp.payload;
    if (payload is! Map<String, dynamic>) return null;
    try {
      final uid = owner.owner.uid;
      if (uid.isNotEmpty && owner.isCurrent) {
        await SqliteService.to.transaction(
          (txn) => GroupPeerLeave.checkPage(
            txn,
            uid,
            gid,
            IMBoyHttpResponse.payloadList(payload),
          ),
        );
      }
      if (uid.isEmpty &&
          owner.session == AccountPreferences.capture().session &&
          !owner.session.transitioning) {
        // An unbound response has no local account records and cannot be saved.
        return payload;
      }
      if (!owner.isCurrent) {
        throw StateError('Group member page account changed');
      }
      return payload;
    } catch (_) {
      if (strict) rethrow;
      return null;
    }
  }

  Future<Map<String, dynamic>?> join({
    required String gid,
    required List<String> memberUserIds,
  }) async {
    final owner = AccountPreferences.capture();
    // The server treats the invitation as a set. Keep the same request ID
    // for an uncertain retry of that exact set, even if UI selection order
    // changed, but never reuse a confirmed invitation for a later tenure.
    final requested = memberUserIds.toSet().toList()..sort();
    final body = {'gid': gid, 'member_uids': requested};
    final setDigest = sha256.convert(utf8.encode(jsonEncode(requested)));
    final IMBoyHttpResponse resp;
    try {
      resp = await dispatchSavedRequest(
        account: owner.owner.uid,
        operation: 'group_member_join',
        scopeId: '$gid:$setDigest',
        payload: body,
        guard: () {
          if (owner.owner.uid.isEmpty || !owner.isCurrent) {
            throw const GroupMemberApiException(
              409,
              'group operation session changed',
            );
          }
        },
        dispatch: (id) =>
            post(API.groupMemberJoin, data: {...body, 'request_id': id}),
        // A definitive request rejection does not leave a pending invitation.
        // Unknown/network/availability outcomes retain the exact request ID.
        isConfirmed: (response) =>
            response.ok ||
            const {400, 403, 404, 409, 422}.contains(response.code),
      );
    } on PendingRequestConflict {
      throw const GroupMemberApiException(409, 'pending_group_invitation');
    }

    if (!resp.ok) {
      // 失败必须抛出并透传服务端消息：邀请向导把 join 包成 Future<void>
      // 可选关系，null 返回会把失败伪装成成功（批次152 实测）。
      throw GroupMemberApiException(
        resp.code,
        resp.msg,
        rejectedMembers: resp.code == 409
            ? _joinRejections(resp.payload, requested.toSet())
            : const {},
      );
    }
    return resp.payload is Map<String, dynamic>
        ? resp.payload as Map<String, dynamic>
        : null;
  }

  Map<String, String> _joinRejections(Object? payload, Set<String> requested) {
    final rejected = IMBoyHttpResponse.payloadAsMap(payload)['rejected'];
    if (rejected is! List) return const {};
    final result = <String, String>{};
    for (final item in rejected) {
      if (item is! Map) return const {};
      final id = channelDecimalId(item['user_id']);
      final reason = item['reason'];
      if (id == null ||
          !requested.contains(id) ||
          result.containsKey(id) ||
          reason is! String ||
          reason.isEmpty) {
        return const {};
      }
      result[id] = reason;
    }
    return Map.unmodifiable(result);
  }

  Future<Map<String, dynamic>?> leave({
    required String gid,
    required List<String> memberUserIds,
  }) async {
    IMBoyHttpResponse resp = await post(
      API.groupMemberLeave,
      data: {'gid': gid, 'member_uids': memberUserIds},
    );

    if (!resp.ok) {
      // 透出服务端中文错误消息（如"仅群主可踢出管理员"），页面层不再重复兜底
      if (resp.msg.isNotEmpty) {
        AppLoading.showBackendError(resp.msg);
      }
      return null;
    }
    return resp.payload is Map<String, dynamic>
        ? resp.payload as Map<String, dynamic>
        : null;
  }

  Future<bool> changeAlias(String gid, String alias) async {
    IMBoyHttpResponse resp = await post(
      API.groupMemberAlias,
      data: {'gid': gid, 'alias': alias},
    );
    return resp.ok;
  }

  Future<IMBoyHttpResponse> journalAliasContext(String gid) =>
      get(API.groupMemberAlias, queryParameters: {'gid': gid});

  Future<IMBoyHttpResponse> changeJournalAlias(Map<String, dynamic> request) =>
      put(API.groupMemberAlias, data: request);

  Future<Map<String, dynamic>?> sameGroup(String uid1, String uid2) async {
    IMBoyHttpResponse resp = await get(
      API.groupMemberSameGroup,
      queryParameters: {'uid1': uid1, 'uid2': uid2},
    );

    if (!resp.ok) {
      return null;
    }
    return resp.payload is Map<String, dynamic>
        ? resp.payload as Map<String, dynamic>
        : null;
  }

  /// 更新群成员角色
  /// [gid] 群组ID
  /// [userId] 成员用户ID
  /// [role] 角色: 1 成员  2 嘉宾  3 管理员 4 群主
  Future<bool> updateRole({
    required String gid,
    required String userId,
    required int role,
    String? requestId,
  }) async {
    final owner = AccountPreferences.capture();
    final payload = {'gid': gid, 'user_id': userId, 'role': role};
    bool hasReceipt(IMBoyHttpResponse response) {
      final body = response.payload;
      return response.ok &&
          body is Map &&
          (body['result'] == 'committed' || body['result'] == 'duplicate') &&
          body['journal_event_id'] is String;
    }

    final IMBoyHttpResponse resp;
    try {
      resp = await dispatchSavedRequest(
        account: owner.owner.uid,
        operation: 'group_member_role',
        scopeId: '$gid:$userId',
        payload: payload,
        requestId: requestId,
        guard: () {
          if (owner.owner.uid.isEmpty || !owner.isCurrent) {
            throw StateError('group operation session changed');
          }
        },
        dispatch: (id) =>
            post(API.groupMemberRole, data: {...payload, 'request_id': id}),
        isConfirmed: hasReceipt,
      );
    } on PendingRequestConflict {
      AppLoading.showBackendError('pending_group_role_change');
      return false;
    }

    // 透出服务端中文错误消息（如"仅群主可设置管理员"），页面层不再重复兜底
    if (!resp.ok && resp.msg.isNotEmpty) {
      AppLoading.showBackendError(resp.msg);
    }
    return hasReceipt(resp);
  }

  /// 禁言群成员。
  /// [gid] 群组 ID。
  /// [userId] 成员用户 ID。
  /// [duration] 禁言时长（秒），**必须 > 0**。
  ///
  /// 注意：后端 `group_member_handler.erl` 在 `Duration =< 0` 时直接返回错误
  /// `"禁言时长必须大于0"`，不会做解禁处理。取消禁言请用独立方法 [unmute]
  /// （slice-9a/9b 已落地）。
  ///
  /// 抛出 [ArgumentError]：当 `duration <= 0` 时；不发送任何网络请求。
  Future<bool> mute({
    required String gid,
    required String userId,
    required int duration,
  }) async {
    if (duration <= 0) {
      throw ArgumentError.value(
        duration,
        'duration',
        '禁言时长必须大于 0 秒；取消禁言请使用独立的 unmute action',
      );
    }
    IMBoyHttpResponse resp = await post(
      API.groupMemberMute,
      data: {
        'gid': gid,
        'user_id': userId,
        'duration': duration,
        ..._muteRequest(),
      },
    );

    // 透出服务端中文错误消息（如"禁言时长必须大于0"），页面层不再重复兜底
    if (!resp.ok && resp.msg.isNotEmpty) {
      AppLoading.showBackendError(resp.msg);
    }
    return resp.ok;
  }

  /// 解除群成员禁言。
  /// [gid] 群组 ID。
  /// [userId] 成员用户 ID。
  ///
  /// 对应后端（slice-9b）：`POST /api/v1/group_member/unmute`，将 `mute_until`
  /// 设为 0 / NULL 并广播 `group_member_mute` 通知（mute_until=0）让客户端
  /// 同步本地 Repo。
  Future<bool> unmute({required String gid, required String userId}) async {
    IMBoyHttpResponse resp = await post(
      API.groupMemberUnmute,
      data: {'gid': gid, 'user_id': userId, ..._muteRequest()},
    );

    // 透出服务端中文错误消息，页面层不再重复兜底
    if (!resp.ok && resp.msg.isNotEmpty) {
      AppLoading.showBackendError(resp.msg);
    }
    return resp.ok;
  }

  static Map<String, Object> _muteRequest() {
    final random = Random.secure();
    return {
      'request_id': List.generate(
        16,
        (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
      ).join(),
      'issued_at_ms': DateTime.now().millisecondsSinceEpoch,
    };
  }
}
