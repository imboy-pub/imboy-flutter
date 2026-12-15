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
}
