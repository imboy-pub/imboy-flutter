import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:imboy/config/router/routes/group_routes.dart';
import 'package:imboy/page/group/group_detail/group_detail_provider.dart';

void main() {
  testWidgets(
    'stacked group detail routes keep independent membership totals',
    (tester) async {
      final routes = groupRoutes();
      final detail = routes.first.routes.whereType<GoRoute>().singleWhere(
        (route) => route.name == 'group_detail',
      );
      final router = GoRouter(routes: routes, initialLocation: '/group');
      addTearDown(router.dispose);
      await tester.pumpWidget(const SizedBox());
      final context = tester.element(find.byType(SizedBox));
      final root = ProviderContainer();
      addTearDown(root.dispose);

      ProviderContainer open(String id) {
        final uri = Uri.parse('/group/detail/$id');
        final page = detail.pageBuilder!(
          context,
          GoRouterState(
            router.configuration,
            uri: uri,
            matchedLocation: uri.path,
            fullPath: detail.path,
            pathParameters: {'groupId': id},
            pageKey: ValueKey(id),
          ),
        ) as CupertinoPage;
        final scope = page.child as ProviderScope;
        final local = ProviderContainer(
          parent: root,
          overrides: scope.overrides,
        );
        addTearDown(local.dispose);
        return local;
      }

      final first = open('1001');
      final second = open('1002');
      first.read(groupDetailProvider.notifier).setMemberCount(30);
      second.read(groupDetailProvider.notifier).setMemberCount(6);
      first.read(groupDetailProvider.notifier).syncMemberCount(29);
      expect(first.read(groupDetailProvider).memberCount, 29);
      expect(second.read(groupDetailProvider).memberCount, 6);
    },
  );
}
