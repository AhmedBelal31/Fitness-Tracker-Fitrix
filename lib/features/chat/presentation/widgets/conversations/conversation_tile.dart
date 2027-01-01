import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../data/models/chat_conversation.dart';

class ConversationTile extends StatelessWidget {
  final ChatConversation conversation;

  const ConversationTile({super.key, required this.conversation});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hasUnread = conversation.unreadCount > 0;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);
    final initial = conversation.otherUserName.isNotEmpty
        ? conversation.otherUserName[0].toUpperCase()
        : '?';

    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      leading: Stack(
        children: [
          CircleAvatar(
            radius: 28.r,
            backgroundColor: primaryGreen.withValues(alpha: 0.2),
            backgroundImage:
                conversation.otherUserImage != null &&
                    conversation.otherUserImage!.isNotEmpty
                ? NetworkImage(conversation.otherUserImage!)
                : null,
            child:
                conversation.otherUserImage == null ||
                    conversation.otherUserImage!.isEmpty
                ? Text(
                    initial,
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: primaryGreen,
                    ),
                  )
                : null,
          ),
          if (conversation.isOnline)
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: 14.w,
                height: 14.w,
                decoration: BoxDecoration(
                  color: ColorsManager.success,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    width: 2,
                  ),
                ),
              ),
            ),
        ],
      ),
      title: Row(
        children: [
          Expanded(
            child: Text(
              conversation.otherUserName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: hasUnread ? FontWeight.bold : FontWeight.w600,
                color: ColorsManager.getPrimaryText(context),
              ),
            ),
          ),
          if (conversation.lastMessageAt != null)
            Text(
              _formatTime(conversation.lastMessageAt!),
              style: TextStyle(
                fontSize: 12.sp,
                color: hasUnread
                    ? primaryGreen
                    : ColorsManager.getSecondaryText(context),
                fontWeight: hasUnread ? FontWeight.bold : FontWeight.normal,
              ),
            ),
        ],
      ),
      subtitle: Row(
        children: [
          Expanded(
            child: Text(
              conversation.lastMessage ?? 'No messages yet',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 14.sp,
                color: hasUnread
                    ? ColorsManager.getPrimaryText(context)
                    : ColorsManager.getSecondaryText(context),
                fontWeight: hasUnread ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
          if (hasUnread)
            Container(
              margin: EdgeInsets.only(left: 8.w),
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: primaryGreen,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Text(
                '${conversation.unreadCount}',
                style: TextStyle(
                  fontSize: 10.sp,
                  color: isDark
                      ? ColorsManager.darkScaffold
                      : ColorsManager.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
      onTap: () => Navigator.pushNamed(
        context,
        Routes.chat,
        arguments: {
          'conversationId': conversation.id,
          'otherUserId': conversation.otherUserId,
          'otherUserName': conversation.otherUserName,
        },
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    final difference = DateTime.now().difference(dateTime);
    if (difference.inDays == 0) return DateFormat('HH:mm').format(dateTime);
    if (difference.inDays == 1) return 'Yesterday';
    if (difference.inDays < 7) return DateFormat('EEE').format(dateTime);
    return DateFormat('MMM d').format(dateTime);
  }
}
