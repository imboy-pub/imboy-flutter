import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/mine/storage_space/storage_space_page.dart';
import 'package:imboy/page/mine/storage_space/storage_space_provider.dart';
import 'package:imboy/page/mine/storage_space/storage_space_snapshot.dart';

class _QuotaFixture extends StorageSpaceNotifier {
  @override
  StorageSpaceState build() => const StorageSpaceState(
    kind: StorageSpaceKind.browserQuota,
    totalDiskSpace: 10750 * 1000 * 1000,
    freeDiskSpace: 10750 * 1000 * 1000 - 17 * 1000 * 1000,
    usedDiskSpace: 17 * 1000 * 1000,
    appBytes: 17 * 1000 * 1000,
  );

  @override
  Future<void> initData() async {}
}

Widget _app(StorageSpaceNotifier Function() factory) {
  return ProviderScope(
    overrides: [storageSpaceProvider.overrideWith(factory)],
    child: TranslationProvider(
      child: MaterialApp(
        locale: const Locale('zh', 'CN'),
        supportedLocales: const [Locale('zh', 'CN')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        home: const StorageSpacePage(),
      ),
    ),
  );
}

void main() {
  testWidgets('Web 配额语义展示：不出现设备已用/应用大小等原生标签', (tester) async {
    await tester.pumpWidget(_app(_QuotaFixture.new));
    await tester.pumpAndSettle();

    expect(find.textContaining('剩余配额'), findsOneWidget);
    expect(find.textContaining('占站点配额'), findsOneWidget);
    expect(find.textContaining('设备已使用空间'), findsNothing);
    expect(find.textContaining('设备可用空间'), findsNothing);
    expect(find.textContaining('用户数据'), findsNothing);
    expect(find.textContaining('应用大小'), findsNothing);
    expect(find.textContaining('临时缓存'), findsOneWidget);
  });
}
