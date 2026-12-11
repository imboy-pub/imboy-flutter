import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/schedule_invalidate_s2c.dart';

/// B′ schedule_invalidate 消费侧纯逻辑契约（O3.2 §1.4 防乱序 + §1.6 分类）
void main() {
  setUp(() {
    resetScheduleRefetchForTest();
  });

  group('parseScheduleUpdatedAtMs 双形态防御解析', () {
    test('int 毫秒直取（HTTP 线 *_at 约定形态）', () {
      expect(parseScheduleUpdatedAtMs(1797003721845), 1797003721845);
    });

    test('十进制字符串毫秒', () {
      expect(parseScheduleUpdatedAtMs('1797003721'), 1797003721);
    });

    test('RFC3339 字符串（B′ 事件 payload 形态）', () {
      final got = parseScheduleUpdatedAtMs('2026-12-11T15:38:25.578999Z');
      expect(
        got,
        DateTime.utc(2026, 12, 11, 15, 38, 25, 578, 999).millisecondsSinceEpoch,
      );
    });

    test('非法形态返回 null（调用方按"一律应用"处理）', () {
      expect(parseScheduleUpdatedAtMs(null), isNull);
      expect(parseScheduleUpdatedAtMs(''), isNull);
      expect(parseScheduleUpdatedAtMs('not-a-time'), isNull);
      expect(parseScheduleUpdatedAtMs(-5), isNull);
    });
  });

  group('isIncomingStale 乱序裁决（明显更旧=跳过；异常一律应用）', () {
    test('incoming 明显更旧 → true（跳过）', () {
      expect(isIncomingStale(1000, 2000), isTrue);
    });

    test('incoming 更新 → false（应用）', () {
      expect(isIncomingStale(3000, 2000), isFalse);
    });

    test('相等 → false（一律应用，偏向服务端真相）', () {
      expect(isIncomingStale(2000, 2000), isFalse);
    });

    test('任一方无法解析 → false（一律应用）', () {
      expect(isIncomingStale(null, 2000), isFalse);
      expect(isIncomingStale(2000, null), isFalse);
      expect(isIncomingStale('garbage', 'garbage'), isFalse);
    });
  });

  group('detail 终态分类（O3.2 §1.6 表）', () {
    test('401 族/403/404/400/910 = 终态', () {
      for (final code in const [400, 401, 403, 404, 705, 706, 910]) {
        expect(
          isScheduleDetailTerminalCode(code),
          isTrue,
          reason: 'code=$code',
        );
      }
    });

    test('5xx/网络类/未知 = 瞬态', () {
      for (final code in const [500, 502, 503, -1, 0]) {
        expect(
          isScheduleDetailTerminalCode(code),
          isFalse,
          reason: 'code=$code',
        );
      }
    });
  });
}
