import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../user_requests/data/trainer.dart';
import 'open_chat_helper.dart';

class TrainerChatTile extends StatelessWidget {
  final Trainer trainer;

  const TrainerChatTile({super.key, required this.trainer});

  @override
  Widget build(BuildContext context) {
    final primaryGreen = ColorsManager.getPrimaryGreen(context);
    final hasImage = trainer.image != null && trainer.image!.isNotEmpty;

    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      leading: CircleAvatar(
        radius: 28.r,
        backgroundColor: primaryGreen.withValues(alpha: 0.2),
        backgroundImage: hasImage ? NetworkImage(trainer.image!) : null,
        child: hasImage
            ? null
            : Text(
                trainer.name.isNotEmpty ? trainer.name[0].toUpperCase() : 'T',
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: primaryGreen,
                ),
              ),
      ),
      title: Text(
        trainer.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w600,
          color: ColorsManager.getPrimaryText(context),
        ),
      ),
      subtitle: Text(
        trainer.email ?? 'No email',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 14.sp,
          color: ColorsManager.getSecondaryText(context),
        ),
      ),
      trailing: Icon(Icons.chat_bubble_outline, color: primaryGreen),
      onTap: () => openOrCreateChat(
        context: context,
        otherUserId: trainer.id,
        otherUserName: trainer.name,
        otherUserImage: trainer.image,
      ),
    );
  }
}
