part of 'user_profile_service_test.dart';

void _profileMediaRecoveryCases() {
  test('媒体恢复后已切账号会在任何 profile PUT 前拒绝', () async {
    var writes = 0;
    final ok = await UserProfileService.updateField(
      'avatar',
      'public/older-owner',
      expectedSession: const UserProfileSessionSnapshot(
        uid: '101',
        generation: 1,
        environment: 'local',
        endpoint: 'qa',
      ),
      readSession: () => const UserProfileSessionSnapshot(
        uid: '202',
        generation: 2,
        environment: 'local',
        endpoint: 'qa',
      ),
      httpPut: (_) async {
        writes++;
        return IMBoyHttpResponse.success(<String, dynamic>{});
      },
    );
    expect(ok, isFalse);
    expect(writes, 0);
  });
}
