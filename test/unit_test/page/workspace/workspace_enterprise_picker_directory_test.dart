import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/workspace/workspace_enterprise_member_picker.dart';
import 'package:imboy/modules/organization/domain/human_directory_models.dart';
import 'package:imboy/modules/organization/presentation/human_directory_controller.dart';

import '../../../organization/human_directory_controller_test.dart'
    show FakeSource;

void main() {
  testWidgets('搜索第 61 人时保留旧选择并禁选不合格人员', (tester) async {
    const organizationId = '73101';
    const target = HumanDirectoryMember(
      userId: '10061',
      displayName: 'Directory member 61',
    );
    final source = FakeSource()
      ..membersPage = HumanDirectoryPage(
        list: [
          for (var index = 1; index <= 50; index++)
            HumanDirectoryMember(
              userId: '${10000 + index}',
              displayName: 'Directory member $index',
            ),
        ],
        cursor: 'first-50',
        hasMore: true,
      );
    final controller = HumanDirectoryController(dataSource: source);
    addTearDown(controller.dispose);
    controller.configure(
      accountKey: 'fixture-account',
      organizationId: organizationId,
    );
    source.pendingDepartments.single.complete(
      const HumanDirectoryPage(list: [], cursor: null, hasMore: false),
    );
    final selected = <String>{};
    await tester.pumpWidget(
      TranslationProvider(
        child: ProviderScope(
          child: MaterialApp(
            home: Scaffold(
              body: StatefulBuilder(
                builder: (context, setState) => WorkspaceEnterpriseMemberPicker(
                  directory: controller,
                  selectedIds: selected,
                  disabledReasonFor: (id) =>
                      id == '10062' ? 'Unavailable' : null,
                  eligibleHintFor: (id) =>
                      id == '10061' || id == '10062' ? 'Joins workspace' : null,
                  onToggle: (id) => setState(() {
                    if (!selected.add(id)) selected.remove(id);
                  }),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Directory member 1'));
    await tester.pump();
    expect(selected, {'10001'});
    expect(find.text(target.displayName), findsNothing);
    await tester.enterText(find.byType(CupertinoSearchTextField), 'member 61');
    await tester.pump();
    expect(source.searchCalls, ['$organizationId|q=member 61|c=-']);
    source.pendingSearch.single.completeError(StateError('synthetic offline'));
    await tester.pumpAndSettle();
    expect(find.text(t.common.searchNoResults), findsNothing);
    await tester.tap(find.text(t.common.retry));
    await tester.pump();
    expect(source.searchCalls, [
      '$organizationId|q=member 61|c=-',
      '$organizationId|q=member 61|c=-',
    ]);
    source.pendingSearch.last.complete(
      const HumanDirectoryPage(
        list: [
          HumanDirectorySearchItem(type: 'member', member: target),
          HumanDirectorySearchItem(
            type: 'member',
            member: HumanDirectoryMember(
              userId: '10062',
              displayName: 'Inactive member',
            ),
          ),
        ],
        cursor: null,
        hasMore: false,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Joins workspace'), findsOneWidget);
    expect(find.text('Unavailable'), findsOneWidget);

    expect(find.text('Directory member 1'), findsNothing);
    expect(find.text('Unavailable'), findsOneWidget);
    await tester.tap(find.text('Inactive member'), warnIfMissed: false);
    await tester.tap(find.text(target.displayName));
    await tester.pump();
    expect(selected, {'10001', target.userId});
    expect(source.memberCalls.first, '$organizationId|d=-|c=-');
  });

  testWidgets('加载下一页时保持已有选择并合并重复成员', (tester) async {
    const first = HumanDirectoryMember(userId: '101', displayName: 'First');
    const second = HumanDirectoryMember(userId: '102', displayName: 'Second');
    final source = FakeSource()
      ..membersPage = const HumanDirectoryPage(
        list: [first],
        cursor: 'next-members',
        hasMore: true,
      );
    final controller = HumanDirectoryController(dataSource: source);
    addTearDown(controller.dispose);
    controller.configure(accountKey: 'fixture', organizationId: '73101');
    source.pendingDepartments.single.complete(
      const HumanDirectoryPage(list: [], cursor: null, hasMore: false),
    );
    final selected = <String>{};
    await tester.pumpWidget(
      TranslationProvider(
        child: ProviderScope(
          child: MaterialApp(
            home: Scaffold(
              body: StatefulBuilder(
                builder: (context, setState) => WorkspaceEnterpriseMemberPicker(
                  directory: controller,
                  selectedIds: selected,
                  disabledReasonFor: (_) => null,
                  onToggle: (id) => setState(() => selected.add(id)),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('First'));
    source.membersPage = const HumanDirectoryPage(
      list: [first, second],
      cursor: null,
      hasMore: false,
    );
    await tester.tap(find.text(t.common.loadMore));
    await tester.pumpAndSettle();
    expect(source.memberCalls.last, '73101|d=-|c=next-members');
    expect(find.text('First'), findsOneWidget);
    expect(find.text(t.common.loadMore), findsNothing);
    await tester.tap(find.text('Second'));
    expect(selected, {'101', '102'});
  });

  testWidgets('切换企业重置搜索输入并忽略上一企业的迟到响应', (tester) async {
    final source = FakeSource();
    final controller = HumanDirectoryController(dataSource: source);
    addTearDown(controller.dispose);
    controller.configure(
      accountKey: 'fixture-account',
      organizationId: '73101',
    );
    await tester.pumpWidget(
      TranslationProvider(
        child: ProviderScope(
          child: MaterialApp(
            home: Scaffold(
              body: WorkspaceEnterpriseMemberPicker(
                directory: controller,
                selectedIds: const {},
                disabledReasonFor: (_) => null,
                onToggle: (_) {},
              ),
            ),
          ),
        ),
      ),
    );
    await tester.enterText(find.byType(CupertinoSearchTextField), 'member');
    await tester.pump();
    final previousResponse = source.pendingSearch.single;

    controller.configure(
      accountKey: 'fixture-account',
      organizationId: '73102',
    );
    await tester.pump();
    expect(
      tester.widget<EditableText>(find.byType(EditableText)).controller.text,
      isEmpty,
    );
    await tester.enterText(find.byType(CupertinoSearchTextField), 'member');
    await tester.pump();
    expect(source.searchCalls, ['73101|q=member|c=-', '73102|q=member|c=-']);
    source.pendingSearch.last.complete(_memberSearchResult('20061'));
    await tester.pumpAndSettle();
    previousResponse.complete(_memberSearchResult('10061'));
    await tester.pumpAndSettle();

    expect(
      find.byKey(const ValueKey('enterprise-picker-member-20061')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('enterprise-picker-member-10061')),
      findsNothing,
    );
    expect(controller.search.loading, isFalse);
  });
}

HumanDirectoryPage<HumanDirectorySearchItem> _memberSearchResult(String id) {
  return HumanDirectoryPage(
    list: [
      HumanDirectorySearchItem(
        type: 'member',
        member: HumanDirectoryMember(
          userId: id,
          displayName: 'Directory member',
        ),
      ),
    ],
    cursor: null,
    hasMore: false,
  );
}
