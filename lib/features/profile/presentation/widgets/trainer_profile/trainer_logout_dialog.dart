import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/core/theming/styles.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';

void showTrainerLogoutDialog(BuildContext context) {
  final s = S.of(context);
  showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(s.logout, style: TextStyles.headline3),
      content: Text(
        'Are you sure you want to logout?',
        style: TextStyles.bodyMedium,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(dialogContext);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Logged out successfully'),
                backgroundColor: ColorsManager.success,
              ),
            );
          },
          style: ElevatedButton.styleFrom(backgroundColor: ColorsManager.error),
          child: Text(s.logout),
        ),
      ],
    ),
  );
}
