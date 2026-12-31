import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/get_it.dart';
import '../cubits/chat_cubit.dart';
import '../widgets/chat/chat_screen_body.dart';

class ChatScreen extends StatelessWidget {
  final String? conversationId;
  final String otherUserId;
  final String otherUserName;
  final String? otherUserImage;

  const ChatScreen({
    super.key,
    this.conversationId,
    required this.otherUserId,
    required this.otherUserName,
    this.otherUserImage,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = di.get<ChatCubit>();
        if (conversationId != null && conversationId!.isNotEmpty) {
          cubit.loadMessages(conversationId: conversationId!);
        }
        return cubit;
      },
      child: ChatScreenBody(
        conversationId: conversationId,
        otherUserId: otherUserId,
        otherUserName: otherUserName,
        otherUserImage: otherUserImage,
      ),
    );
  }
}
