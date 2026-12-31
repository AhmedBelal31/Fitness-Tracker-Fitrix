import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../data/models/chat_message.dart';
import '../../cubits/chat_cubit.dart';
import 'chat_empty_state.dart';
import 'chat_messages_list.dart';

void showChatErrorSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message), backgroundColor: ColorsManager.error),
  );
}

class ChatMessagesPanel extends StatelessWidget {
  final List<ChatMessage> localMessages;
  final ScrollController scrollController;
  final bool Function(String senderId) isMyMessage;
  final ValueChanged<ChatMessage> onMessageSent;
  final ValueChanged<String> onConversationLoaded;

  const ChatMessagesPanel({
    super.key,
    required this.localMessages,
    required this.scrollController,
    required this.isMyMessage,
    required this.onMessageSent,
    required this.onConversationLoaded,
  });

  List<ChatMessage> _mergeMessages(ChatState state) {
    final allMessages = state is MessagesLoaded
        ? [...state.messages]
        : <ChatMessage>[];
    for (final localMsg in localMessages) {
      if (!allMessages.any((m) => m.id.toString() == localMsg.id.toString())) {
        allMessages.insert(0, localMsg);
      }
    }
    allMessages.sort((a, b) => b.sentAt.compareTo(a.sentAt));
    return allMessages;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ChatCubit, ChatState>(
      listener: (context, state) {
        if (state is MessageSent) {
          onMessageSent(state.message);
        } else if (state is MessagesLoaded) {
          onConversationLoaded(state.conversation.id);
        } else if (state is ChatError) {
          showChatErrorSnackBar(context, state.message);
        }
      },
      builder: (context, state) {
        if (state is ChatLoading && localMessages.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(color: ColorsManager.primaryGreen),
          );
        }
        final messages = _mergeMessages(state);
        if (messages.isEmpty) return const ChatEmptyState();
        return ChatMessagesList(
          messages: messages,
          scrollController: scrollController,
          isMyMessage: isMyMessage,
        );
      },
    );
  }
}
