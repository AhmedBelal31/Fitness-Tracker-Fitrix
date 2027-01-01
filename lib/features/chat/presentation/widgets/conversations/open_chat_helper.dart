import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../cubits/chat_cubit.dart';

Future<void> openOrCreateChat({
  required BuildContext context,
  required String otherUserId,
  required String otherUserName,
  String? otherUserImage,
}) async {
  final s = S.of(context);
  showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => const Center(
      child: CircularProgressIndicator(color: ColorsManager.primaryGreen),
    ),
  );

  await context.read<ChatCubit>().getOrCreateConversation(
    otherUserId: otherUserId,
  );
  if (!context.mounted) return;
  Navigator.pop(context);

  final state = context.read<ChatCubit>().state;
  if (state is MessagesLoaded) {
    Navigator.pushNamed(
      context,
      Routes.chat,
      arguments: {
        'conversationId': state.conversation.id,
        'otherUserId': otherUserId,
        'otherUserName': otherUserName,
        'otherUserImage': otherUserImage,
      },
    );
  } else if (state is ChatError && context.mounted) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Row(
          children: [
            Icon(
              Icons.warning_amber_rounded,
              color: ColorsManager.warning,
              size: 28.sp,
            ),
            SizedBox(width: 12.w),
            Expanded(child: Text(s.cannot_start_chat)),
          ],
        ),
        content: Text(state.message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(s.ok),
          ),
        ],
      ),
    );
  }
}
