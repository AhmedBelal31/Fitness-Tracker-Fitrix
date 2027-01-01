import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/models/progress_models.dart';

class MeasurementMetricSelector extends StatelessWidget {
  final MeasurementCardType selectedMetric;
  final ValueChanged<MeasurementCardType> onMetricChanged;

  const MeasurementMetricSelector({
    super.key,
    required this.selectedMetric,
    required this.onMetricChanged,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: isDark ? ColorsManager.darkBorder : ColorsManager.lightBorder,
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
        children: [
          _MetricChip(
            label: s.weight,
            icon: Icons.monitor_weight_outlined,
            type: MeasurementCardType.weight,
            selectedType: selectedMetric,
            onTap: () => onMetricChanged(MeasurementCardType.weight),
          ),
          SizedBox(width: 4.w),
          _MetricChip(
            label: s.body_fat,
            icon: Icons.water_drop_outlined,
            type: MeasurementCardType.bodyFat,
            selectedType: selectedMetric,
            onTap: () => onMetricChanged(MeasurementCardType.bodyFat),
          ),
          SizedBox(width: 4.w),
          _MetricChip(
            label: s.muscle_mass,
            icon: Icons.fitness_center_outlined,
            type: MeasurementCardType.muscleMass,
            selectedType: selectedMetric,
            onTap: () => onMetricChanged(MeasurementCardType.muscleMass),
          ),
        ],
      ),
    );
  }
}

class _MetricChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final MeasurementCardType type;
  final MeasurementCardType selectedType;
  final VoidCallback onTap;

  const _MetricChip({
    required this.label,
    required this.icon,
    required this.type,
    required this.selectedType,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = selectedType == type;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fgColor = isSelected
        ? (isDark ? ColorsManager.darkScaffold : Colors.white)
        : (isDark ? Colors.white : ColorsManager.secondaryText);

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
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
            children: [
              Icon(icon, size: 16.sp, color: fgColor),
              SizedBox(width: 4.w),
              Flexible(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: fgColor,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
