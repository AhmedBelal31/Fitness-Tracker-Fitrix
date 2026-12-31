import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';

class ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String otherUserName;
  final String? otherUserImage;
  final bool showAvatar;

  const ChatAppBar({
    super.key,
    required this.otherUserName,
    this.otherUserImage,
    this.showAvatar = true,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final backgroundColor = ColorsManager.getSecondaryGreen(
      context,
    ).withValues(alpha: 0.65);

    if (!showAvatar) {
      return AppBar(
        backgroundColor: backgroundColor,
        title: Text(otherUserName),
      );
    }

    final hasImage = otherUserImage != null && otherUserImage!.isNotEmpty;
    final initial = otherUserName.isNotEmpty
        ? otherUserName[0].toUpperCase()
        : '?';

    return AppBar(
      backgroundColor: backgroundColor,
      elevation: 0,
      title: Row(
        children: [
          Padding(
            padding: EdgeInsets.only(right: 12.w),
            child: CircleAvatar(
              radius: 16.r,
              backgroundColor: hasImage
                  ? null
                  : Colors.white.withValues(alpha: 0.3),
              backgroundImage: hasImage ? NetworkImage(otherUserImage!) : null,
              child: hasImage
                  ? null
                  : Text(
                      initial,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
            ),
          ),
          Expanded(child: Text(otherUserName, overflow: TextOverflow.ellipsis)),
        ],
      ),
    );
  }
}
