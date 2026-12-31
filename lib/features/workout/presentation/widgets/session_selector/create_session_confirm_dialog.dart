import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Future<bool> showCreateSessionConfirmDialog(BuildContext context) async {
  final s = S.of(context);
  final isDark = Theme.of(context).brightness == Brightness.dark;

  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      backgroundColor: Theme.of(dialogContext).cardTheme.color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      title: Text(
        s.confirm_create_session,
        style: TextStyle(color: ColorsManager.getPrimaryText(dialogContext)),
      ),
      content: Text(
        s.are_you_sure,
        style: TextStyle(color: ColorsManager.getSecondaryText(dialogContext)),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(
            s.cancel,
            style: TextStyle(
              color: ColorsManager.getSecondaryText(dialogContext),
            ),
          ),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: ColorsManager.getPrimaryGreen(dialogContext),
          ),
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(
            s.confirm,
            style: TextStyle(
              color: isDark ? ColorsManager.darkScaffold : Colors.white,
            ),
          ),
        ),
      ],
    ),
  );
  return confirmed == true;
}
