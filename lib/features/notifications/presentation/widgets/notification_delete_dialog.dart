import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../generated/l10n.dart';
import '../cubit/notifications_cubit.dart';

void showNotificationDeleteDialog({
  required BuildContext context,
  required String notificationId,
}) {
  final s = S.of(context);
  showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      backgroundColor: ColorsManager.getCardBackground(context),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
      title: Text(
        s.delete_notification,
        style: TextStyle(
          color: ColorsManager.getPrimaryText(context),
          fontWeight: FontWeight.bold,
        ),
      ),
      content: Text(
        s.delete_notification_confirmation,
        style: TextStyle(color: ColorsManager.getSecondaryText(context)),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: Text(
            s.cancel,
            style: TextStyle(color: ColorsManager.getSecondaryText(context)),
          ),
        ),
        ElevatedButton(
          onPressed: () {
            context.read<NotificationsCubit>().deleteNotification(
              notificationId,
            );
            Navigator.pop(dialogContext);
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: ColorsManager.error,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
          child: Text(
            s.delete,
            style: const TextStyle(color: ColorsManager.white),
          ),
        ),
      ],
    ),
  );
}
