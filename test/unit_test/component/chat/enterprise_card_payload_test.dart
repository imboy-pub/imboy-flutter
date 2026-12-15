import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/chat/enterprise_card_payload.dart';
import 'package:imboy/component/chat/message_business_action_card_builder.dart';
import 'package:imboy/component/chat/message_link_card_builder.dart';

void main() {
  const url = 'https://oa.example/announcement';
  const storedLink = {
    'origin': {'kind': 'integration_system', 'sender_kind': 'system'},
    'link_card': {
      'title': 'Quarterly announcement',
      'description': 'Please read',
      'url': url,
    },
  };

  test('decodes the stored link card and retains its origin', () {
    final metadata = flattenCardMeta(storedLink);
    final card = LinkCardPayload.tryParse(metadata);

    expect(card?.title, 'Quarterly announcement');
    expect(card?.description, 'Please read');
    expect(card?.url, url);
    expect(metadata['origin'], same(storedLink['origin']));
  });

  test('preserves flat cards and resolves field priority', () {
    final flat = <String, dynamic>{'title': 'Flat card', 'url': url};
    expect(flattenCardMeta(flat), same(flat));
    expect(LinkCardPayload.tryParse(flattenCardMeta(flat))?.title, 'Flat card');

    final merged = LinkCardPayload.tryParse(
      flattenCardMeta({
        ...storedLink,
        'title': 'Flat card',
        'payload': {'title': 'Legacy', 'description': 'Legacy body'},
      }),
    );
    expect(merged?.title, 'Flat card');
    expect(merged?.description, 'Please read');
  });

  test('rejects invalid nested links and missing titles', () {
    expect(
      LinkCardPayload.tryParse(
        flattenCardMeta({
          'link_card': {'title': 'Unsafe', 'url': 'file:///tmp/oa'},
        }),
      ),
      isNull,
    );
    expect(
      LinkCardPayload.tryParse(
        flattenCardMeta({
          'link_card': {'url': url},
        }),
      ),
      isNull,
    );
  });

  test('chooses a typed business action card without mixing card types', () {
    final metadata = flattenCardMeta({
      ...storedLink,
      'effective_msg_type': 'business_action_card',
      'business_action_card': {
        'title': 'Approve request',
        'action_type': 'open',
        'action_params': {'request_id': '42'},
      },
    });
    final card = BusinessActionCardPayload.tryParse(metadata);
    expect(card?.title, 'Approve request');
    expect(card?.actionType, 'open');
    expect(card?.actionParams, {'request_id': '42'});
    expect(card?.url, isEmpty);
  });
}
