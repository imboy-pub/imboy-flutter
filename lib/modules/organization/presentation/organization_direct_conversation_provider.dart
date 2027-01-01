/// Riverpod providers for organization direct conversation lists (T23).
///
/// The list is keyed by (uid, organizationId) and fetched from the organization
/// authority on every refresh; the account+org scoped display cache is only
/// used for transient/network-failure rendering, never for another org/account
/// or for an explicitly denied request.
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:imboy/modules/organization/domain/organization_direct_conversation.dart';
import 'package:imboy/modules/organization/infrastructure/organization_direct_conversation_api.dart';
import 'package:imboy/modules/organization/infrastructure/organization_direct_conversation_cache.dart';
import 'package:imboy/modules/organization/infrastructure/organization_direct_message_service.dart';
import 'package:imboy/store/repository/user_repo_provider.dart';
import 'package:imboy/store/repository/user_repo_local.dart';

final organizationDirectConversationApiProvider =
    Provider<OrganizationDirectConversationApi>(
      (ref) => OrganizationDirectConversationApi(),
    );

final organizationDirectConversationCacheProvider =
    Provider<OrganizationDirectConversationCache>(
      (ref) => const OrganizationDirectConversationCache(),
    );

final organizationDirectMessageServiceProvider =
    Provider<OrganizationDirectMessageService>(
      (ref) => const OrganizationDirectMessageService(),
    );

typedef OrganizationDirectListScope = ({String uid, String organizationId});

final organizationDirectConversationsProvider = FutureProvider.autoDispose
    .family<List<OrganizationDirectConversation>, OrganizationDirectListScope>((
      ref,
      scope,
    ) async {
      final uid = scope.uid;
      final orgId = scope.organizationId;
      if (uid.isEmpty || orgId.isEmpty) return const [];
      ref.watch(currentUserProvider.select((user) => user?.uid ?? ''));
      final api = ref.watch(organizationDirectConversationApiProvider);
      final cache = ref.watch(organizationDirectConversationCacheProvider);
      try {
        final rows = <String, OrganizationDirectConversation>{};
        var cursor = '';
        for (var page = 0; page < 20; page++) {
          final result = await api.list(orgId, cursor: cursor, limit: 100);
          for (final row in result.list) {
            rows[row.id] = row;
          }
          final next = result.cursor;
          if (!result.hasMore ||
              next.isEmpty ||
              next == cursor ||
              UserRepoLocal.to.currentUid != uid) {
            break;
          }
          cursor = next;
        }
        final ordered = rows.values.toList()
          ..sort((a, b) {
            final ai = BigInt.tryParse(a.id);
            final bi = BigInt.tryParse(b.id);
            if (ai != null && bi != null) return bi.compareTo(ai);
            return b.id.compareTo(a.id);
          });
        if (UserRepoLocal.to.currentUid == uid) {
          await cache.writeList(uid, orgId, ordered);
        }
        return ordered;
      } on OrganizationDirectApiException catch (e) {
        if (e.isUnauthorized || e.isForbidden) {
          await cache.clearOrganization(uid, orgId);
          return const [];
        }
        return cache.readList(uid, orgId);
      } on Object {
        return cache.readList(uid, orgId);
      }
    });
