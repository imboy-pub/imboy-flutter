import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/http/channel_id_response_decoder.dart';
import 'package:imboy/store/api/e2ee_api.dart';

void main() {
  group('E2EEGroupHistoryGrant', () {
    test('只保留授权 payload.gid 的精度，邻组不能通过校验', () {
      const gid = '127035584758941696';
      const neighboringGid = '127035584758941697';
      final response = jsonDecode(
        rewriteChannelIds(
          '{"gid":42,"payload":{"gid":$gid,"session_id":"session-a",'
          '"epoch_id":"session-a","generation_no":2,"start_seq":481,"end_seq":900}}',
          ChannelResponseShape.e2eeGroupHistoryGrant,
        ),
      ) as Map<String, dynamic>;
      final payload = response['payload'] as Map<String, dynamic>;

      expect(response['gid'], 42);
      expect(payload['gid'], gid);
      expect(payload['start_seq'], isA<int>());
      expect(payload['end_seq'], isA<int>());
      expect(
        E2EEGroupHistoryGrant.fromPayload(
          payload,
          expectedGid: gid,
          expectedSessionId: 'session-a',
        ).endSeq,
        900,
      );
      expect(
        () => E2EEGroupHistoryGrant.fromPayload(
          payload,
          expectedGid: neighboringGid,
          expectedSessionId: 'session-a',
        ),
        throwsA(isA<FormatException>()),
      );
    });

    test('解析服务端权威范围并绑定请求 gid', () {
      final grant = E2EEGroupHistoryGrant.fromPayload(
        {
          'gid': '100',
          'session_id': 'session-a',
          'epoch_id': 'session-a',
          'generation_no': 2,
          'start_seq': 481,
          'end_seq': 900,
        },
        expectedGid: '100',
        expectedSessionId: 'session-a',
      );

      expect(grant.gid, '100');
      expect(grant.sessionId, 'session-a');
      expect(grant.generationNo, 2);
      expect(grant.startSeq, 481);
      expect(grant.endSeq, 900);
    });

    test('gid 不一致、非正范围和倒置 end_seq 均拒绝', () {
      for (final payload in [
        {
          'gid': '999',
          'session_id': 'session-a',
          'epoch_id': 'session-a',
          'generation_no': 2,
          'start_seq': 481,
          'end_seq': 900,
        },
        {
          'gid': '100',
          'session_id': 'other',
          'epoch_id': 'other',
          'generation_no': 2,
          'start_seq': 481,
          'end_seq': 900,
        },
        {
          'gid': '100',
          'session_id': 'session-a',
          'epoch_id': 'session-a',
          'generation_no': 0,
          'start_seq': 481,
          'end_seq': 900,
        },
        {
          'gid': '100',
          'session_id': 'session-a',
          'epoch_id': 'session-a',
          'generation_no': 2,
          'start_seq': 481,
          'end_seq': 480,
        },
        {
          'gid': '100',
          'session_id': 'session-a',
          'epoch_id': 'session-a',
          'generation_no': 2,
          'start_seq': 481,
          'end_seq': null,
        },
      ]) {
        expect(
          () => E2EEGroupHistoryGrant.fromPayload(
            payload,
            expectedGid: '100',
            expectedSessionId: 'session-a',
          ),
          throwsA(isA<FormatException>()),
        );
      }
    });
  });
}
