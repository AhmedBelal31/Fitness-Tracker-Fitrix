import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void showSectionExercisesSnackBar({
  required BuildContext context,
  required String message,
  required Color backgroundColor,
  IconData icon = Icons.info,
  required VoidCallback onCleared,
}) {
  final messenger = ScaffoldMessenger.of(context);
  messenger.clearSnackBars();
  messenger.showSnackBar(
    SnackBar(
      content: Row(
        children: [
          Icon(icon, color: Colors.white),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(message, style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
      backgroundColor: backgroundColor,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      duration: const Duration(seconds: 4),
      action: SnackBarAction(
        label: 'Dismiss',
        textColor: Colors.white,
        onPressed: () {
          messenger.hideCurrentSnackBar();
          onCleared();
        },
      ),
      onVisible: () {
        Future.delayed(const Duration(seconds: 4), onCleared);
      },
    ),
  );
}
