import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SetRow extends StatefulWidget {
  final int setNumber;
  final int reps;
  final double weight;
  final bool isCompleted;
  final bool isPersonalRecord;
  final VoidCallback? onTap;

  const SetRow({
    super.key,
    required this.setNumber,
    required this.reps,
    required this.weight,
    required this.isCompleted,
    required this.isPersonalRecord,
    this.onTap,
  });

  @override
  State<SetRow> createState() => _SetRowState();
}

class _SetRowState extends State<SetRow> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);
    final primaryText = ColorsManager.getPrimaryText(context);

    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: _isPressed
              ? primaryGreen.withValues(alpha: isDark ? 0.15 : 0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          children: [
            Container(
              width: 32.w,
              height: 32.w,
              decoration: BoxDecoration(
                color: widget.isCompleted
                    ? ColorsManager.success
                    : (isDark
                          ? ColorsManager.darkInputBackground
                          : Colors.grey[300]),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  '${widget.setNumber}',
                  style: TextStyle(
                    fontSize: 14,
                    color: widget.isCompleted
                        ? Colors.white
                        : (isDark ? Colors.white : Colors.black),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Row(
                children: [
                  Text(
                    '${widget.reps} ${s.reps}',
                    style: TextStyle(fontSize: 14, color: primaryText),
                  ),
                  SizedBox(width: 16.w),
                  Text(
                    '${widget.weight.toInt()} ${s.kg}',
                    style: TextStyle(fontSize: 14, color: primaryText),
                  ),
                  if (widget.isPersonalRecord) ...[
                    SizedBox(width: 8.w),
                    Icon(Icons.star, color: Colors.amber, size: 16.sp),
                  ],
                ],
              ),
            ),
            if (!widget.isCompleted)
              Icon(Icons.edit_outlined, color: primaryGreen, size: 20.sp),
          ],
        ),
      ),
    );
  }
}
