import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/config/native_environment_selection.dart';
import 'package:imboy/service/storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final storage = StorageService.to;

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'env': 'local',
      'changedEnv': true,
    });
    await StorageService.init();
  });

  Future<String> apply({
    String buildEnvironment = 'local',
    bool native = true,
    Future<void> Function(String, String)? clear,
  }) => NativeEnvironmentSelection.apply(
    buildEnvironment: buildEnvironment,
    native: native,
    clearConfiguration: clear ?? (_, _) async {},
  );

  test(
    'old session clears before applying the saved native environment',
    () async {
      await storage.setString(Keys.wsUrl, 'old websocket');
      expect(
        await NativeEnvironmentSelection.request(
          current: 'local',
          target: 'dev',
          clearSession: () async {
            expect(storage.getString('env'), 'local');
            expect(storage.getString(Keys.wsUrl), 'old websocket');
            return true;
          },
        ),
        isTrue,
      );
      expect(storage.getString('env'), 'local');
      final changes = <(String, String)>[];
      Future<void> clear(String previous, String next) async {
        changes.add((previous, next));
        expect(storage.getString('env'), 'local');
        await storage.remove(Keys.wsUrl);
      }

      expect(await apply(clear: clear), 'dev');
      expect(storage.getString('env'), 'dev');
      expect(storage.getString(Keys.wsUrl), isEmpty);
      expect(await apply(clear: clear), 'dev');
      expect(changes, [('local', 'dev')]);
    },
  );

  test(
    'failed sign-out or invalid target never switches environments',
    () async {
      for (final target in ['dev', 'local_home']) {
        expect(
          await NativeEnvironmentSelection.request(
            current: 'local',
            target: target,
            clearSession: () async {
              expect(target, 'dev');
              return false;
            },
          ),
          isFalse,
        );
      }
      expect(
        await apply(clear: (_, _) async => fail('cleared old config')),
        'local',
      );
    },
  );

  test(
    'live old account and failed cleanup block target publication',
    () async {
      expect(
        await NativeEnvironmentSelection.request(
          current: 'local',
          target: 'dev',
          clearSession: () async => true,
        ),
        isTrue,
      );
      await storage.setString(Keys.currentUid, 'old-active-account');
      expect(
        await apply(clear: (_, _) async => fail('old account still active')),
        'local',
      );
      expect(storage.getString('env'), 'local');
      await storage.remove(Keys.currentUid);
      expect(await apply(), 'local');
      expect(
        await NativeEnvironmentSelection.request(
          current: 'local',
          target: 'dev',
          clearSession: () async => true,
        ),
        isTrue,
      );
      await expectLater(
        apply(clear: (_, _) async => throw StateError('cleanup failed')),
        throwsStateError,
      );
      expect(storage.getString('env'), 'local');
      expect(await apply(), 'dev');
    },
  );

  test('production builds and Web ignore a saved native target', () async {
    expect(
      await NativeEnvironmentSelection.request(
        current: 'local',
        target: 'dev',
        clearSession: () async => true,
      ),
      isTrue,
    );
    expect(await apply(native: false), 'local');
    expect(await apply(buildEnvironment: 'pro'), 'pro');
    expect(
      await NativeEnvironmentSelection.request(
        current: 'pro',
        target: 'local',
        clearSession: () async => fail('production switch cannot sign out'),
      ),
      isFalse,
    );
  });
  test('a replacement build cannot move an existing account to another environment', () async {
    await storage.setString(Keys.currentUid, 'old-active-account');
    await expectLater(
      apply(
        buildEnvironment: 'pro',
        clear: (_, _) async => fail('active old account must block transition'),
      ),
      throwsStateError,
    );
    expect(storage.getString('env'), 'local');
    expect(storage.getString(Keys.currentUid), 'old-active-account');
  });
}
