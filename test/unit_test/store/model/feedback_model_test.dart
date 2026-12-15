import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/http/channel_id_response_decoder.dart';
import 'package:imboy/store/model/feedback_model.dart';

void main() {
  test('FeedbackModel keeps exact TSID from decoded feedback page row', () {
    const feedbackId = '107381873581492224';
    final payload =
        jsonDecode(
              rewriteChannelIds(
                '{"payload":{"list":[{"feedback_id":$feedbackId,"reply_count":1,"status":2,"body":"x"}],"total":1}}',
                ChannelResponseShape.feedbackPage,
              ),
            )['payload']
            as Map<String, dynamic>;
    final list = payload['list'] as List;
    final model = FeedbackModel.fromJson(
      Map<String, dynamic>.from(list.first as Map),
    );
    expect(model.feedbackId, feedbackId);
  });

  test('FeedbackModel still accepts small integer IDs', () {
    final model = FeedbackModel.fromJson(const {
      'feedback_id': 9001,
      'status': 1,
    });
    expect(model.feedbackId, '9001');
  });

  test('FeedbackModel.toJson is encodable and round-trips exact ID', () {
    const feedbackId = '107381873581492224';
    final model = FeedbackModel.fromJson(const {
      'feedback_id': feedbackId,
      'app_vsn': '1.0.0',
      'type': 'bugReport',
      'rating': 3,
      'body': 'x',
      'attach': ['u50/file/20260816/a.png'],
      'reply_count': 1,
      'status': 2,
      'created_at': 100,
      'updated_at': 200,
    });

    // go_router 的 route state 走 json.encode；toJson 缺失时会被替换为 null，
    // 导致路由重建后 state.extra 丢失。
    final encoded = jsonEncode({'model': model});
    final decoded = jsonDecode(encoded) as Map<String, dynamic>;
    final restored = FeedbackModel.fromJson(
      Map<String, dynamic>.from(decoded['model'] as Map),
    );
    expect(restored.feedbackId, feedbackId);
    expect(restored.type, 'bugReport');
    expect(restored.body, 'x');
    expect(restored.attach, ['u50/file/20260816/a.png']);
    expect(restored.replyCount, 1);
    expect(restored.status, 2);
    expect(restored.createdAt, 100);
    expect(restored.updatedAt, 200);
  });
}
