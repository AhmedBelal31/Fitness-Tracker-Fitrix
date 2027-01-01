import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/features/progress/data/models/progress_models.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MeasurementTypeSelector extends StatelessWidget {
  final int currentPage;
  final ValueChanged<MeasurementCardType> onSelected;

  const MeasurementTypeSelector({
    super.key,
    required this.currentPage,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final labels = [s.weight, s.body_fat, s.muscle_mass];
    final icons = [
      Icons.monitor_weight_outlined,
      Icons.water_drop_outlined,
      Icons.fitness_center_outlined,
    ];

    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: isDark ? ColorsManager.darkBorder : ColorsManager.lightBorder,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: MeasurementCardType.values.map((type) {
          final isSelected = currentPage == type.index;
          final fgColor = isSelected
              ? (isDark ? ColorsManager.darkScaffold : Colors.white)
              : (isDark ? Colors.white : ColorsManager.secondaryText);

          return Expanded(
            child: GestureDetector(
              onTap: () => onSelected(type),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeInOut,
                margin: EdgeInsets.symmetric(horizontal: 2.w),
                padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 6.w),
                decoration: BoxDecoration(
                  gradient: isSelected
                      ? (isDark
                            ? const LinearGradient(
                                colors: [
                                  ColorsManager.darkPrimaryGreen,
                                  ColorsManager.darkSecondaryGreen,
                                ],
                              )
                            : ColorsManager.primaryGradient)
                      : null,
                  color: isSelected
                      ? null
                      : (isDark
                            ? ColorsManager.darkInputBackground
                            : Colors.transparent),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icons[type.index], size: 16.sp, color: fgColor),
                    SizedBox(width: 4.w),
                    Flexible(
                      child: Text(
                        labels[type.index],
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: fgColor,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w500,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
