import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../data/models/measurement_chart_models.dart';

class ChartTypeSwitcher extends StatelessWidget {
  final ChartType selectedType;
  final Function(ChartType) onTypeChanged;

  const ChartTypeSwitcher({
    super.key,
    required this.selectedType,
    required this.onTypeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _ChartTypeButton(
          type: ChartType.line,
          icon: Icons.show_chart,
          isSelected: selectedType == ChartType.line,
          onTap: () => onTypeChanged(ChartType.line),
        ),
        SizedBox(width: 8.w),
        _ChartTypeButton(
          type: ChartType.bar,
          icon: Icons.bar_chart,
          isSelected: selectedType == ChartType.bar,
          onTap: () => onTypeChanged(ChartType.bar),
        ),
        SizedBox(width: 8.w),
        _ChartTypeButton(
          type: ChartType.area,
          icon: Icons.area_chart,
          isSelected: selectedType == ChartType.area,
          onTap: () => onTypeChanged(ChartType.area),
        ),
      ],
    );
  }
}

class _ChartTypeButton extends StatelessWidget {
  final ChartType type;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _ChartTypeButton({
    required this.type,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          gradient: isSelected
              ? (isDark
                    ? LinearGradient(
                        colors: [
                          ColorsManager.darkPrimaryGreen,
                          ColorsManager.darkSecondaryGreen,
                        ],
                      )
                    : ColorsManager.primaryGradient)
              : null,
          color: isSelected ? null : Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(10.r),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: ColorsManager.getPrimaryGreen(
                      context,
                    ).withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : const [],
        ),
        child: Icon(
          icon,
          size: 20.sp,
          color: isSelected
              ? (isDark ? ColorsManager.darkScaffold : Colors.white)
              : ColorsManager.getSecondaryText(context),
        ),
      ),
    );
  }
}
