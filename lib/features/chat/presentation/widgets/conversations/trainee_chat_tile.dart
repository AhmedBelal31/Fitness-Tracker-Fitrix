import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../trainer/data/models/trainee_data.dart';
import 'open_chat_helper.dart';

class TraineeChatTile extends StatelessWidget {
  final TraineeData trainee;

  const TraineeChatTile({super.key, required this.trainee});

  @override
  Widget build(BuildContext context) {
    final primaryGreen = ColorsManager.getPrimaryGreen(context);
    final hasImage = trainee.image != null && trainee.image!.isNotEmpty;
    final displayName =
        trainee.fullName ?? '${trainee.firstName} ${trainee.lastName}';
    final initials =
        '${trainee.firstName.isNotEmpty ? trainee.firstName[0] : ''}'
                '${trainee.lastName.isNotEmpty ? trainee.lastName[0] : ''}'
            .toUpperCase();

    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      leading: CircleAvatar(
        radius: 28.r,
        backgroundColor: primaryGreen.withValues(alpha: 0.2),
        backgroundImage: hasImage ? NetworkImage(trainee.image!) : null,
        child: hasImage
            ? null
            : Text(
                initials.isNotEmpty ? initials : '?',
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: primaryGreen,
                ),
              ),
      ),
      title: Text(
        displayName,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w600,
          color: ColorsManager.getPrimaryText(context),
        ),
      ),
      subtitle: Text(
        trainee.email,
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
        otherUserId: trainee.id,
        otherUserName: displayName,
        otherUserImage: trainee.image,
      ),
    );
  }
}
