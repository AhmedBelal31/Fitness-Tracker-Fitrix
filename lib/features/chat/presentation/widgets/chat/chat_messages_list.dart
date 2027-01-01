import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../data/models/chat_message.dart';
import 'chat_message_bubble.dart';

class ChatMessagesList extends StatelessWidget {
  final List<ChatMessage> messages;
  final ScrollController scrollController;
  final bool Function(String senderId) isMyMessage;

  const ChatMessagesList({
    super.key,
    required this.messages,
    required this.scrollController,
    required this.isMyMessage,
  });

  bool _isSameDay(DateTime date1, DateTime date2) =>
      date1.year == date2.year &&
      date1.month == date2.month &&
      date1.day == date2.day;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: scrollController,
      reverse: true,
      padding: EdgeInsets.all(16.w),
      itemCount: messages.length,
      itemBuilder: (context, index) {
        final message = messages[index];
        final isMine = isMyMessage(message.senderId);
        final showDate =
            index == messages.length - 1 ||
            !_isSameDay(message.sentAt, messages[index + 1].sentAt);

        return Column(
          children: [
            if (showDate) ChatDateDivider(date: message.sentAt),
            ChatMessageBubble(message: message, isMine: isMine),
          ],
        );
      },
    );
  }
}
