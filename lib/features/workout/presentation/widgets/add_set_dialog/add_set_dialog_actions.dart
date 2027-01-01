import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddSetDialogActions extends StatelessWidget {
  final bool isLoading;
  final bool isEdit;
  final VoidCallback onSubmit;

  const AddSetDialogActions({
    super.key,
    required this.isLoading,
    required this.isEdit,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final foregroundColor = isDark ? ColorsManager.darkScaffold : Colors.white;

    return Row(
      children: [
        Expanded(
          child: TextButton(
            onPressed: isLoading ? null : () => Navigator.pop(context),
            child: Text(
              s.cancel,
              style: TextStyle(
                fontSize: 14,
                color: ColorsManager.getPrimaryText(context),
              ),
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          flex: 2,
          child: ElevatedButton(
            onPressed: isLoading ? null : onSubmit,
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorsManager.getPrimaryGreen(context),
              padding: EdgeInsets.symmetric(vertical: 14.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            child: isLoading
                ? SizedBox(
                    height: 20.h,
                    width: 20.w,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: foregroundColor,
                    ),
                  )
                : Text(
                    isEdit ? s.update : s.add,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: foregroundColor,
                    ),
                  ),
          ),
        ),
      ],
    );
  }
}
