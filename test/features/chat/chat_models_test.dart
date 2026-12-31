import 'package:fitrix/features/chat/data/models/chat_message.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ChatMessage', () {
    test('parses text and image message types safely', () {
      final textMsg = ChatMessage.fromJson({
        'id': 'm-1',
        'conversationId': 'c-1',
        'senderId': 'u-1',
        'senderName': 'Ahmed',
        'content': 'Hi',
        'type': 0,
        'sentAt': '2026-12-30T10:00:00Z',
      });
      expect(textMsg.type, MessageType.text);
      expect(textMsg.isRead, isFalse);

      final imageMsg = ChatMessage.fromJson({
        'id': 'm-2',
        'conversationId': 'c-1',
        'senderId': 'u-1',
        'senderName': 'Ahmed',
        'content': '',
        'type': 1,
        'attachmentUrl': 'https://example.com/a.jpg',
        'sentAt': '2026-12-30T10:01:00Z',
      });
      expect(imageMsg.type, MessageType.image);
      expect(imageMsg.attachmentUrl, 'https://example.com/a.jpg');
    });
  });
}
