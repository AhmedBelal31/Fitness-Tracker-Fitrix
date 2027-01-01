import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/styles.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/mock_data.dart';
import 'user_home_section_header.dart';

class UserHomeBodyProgress extends StatelessWidget {
  const UserHomeBodyProgress({super.key});

  @override
  Widget build(BuildContext context) {
    final bodyProgress = MockData.getMockUserDashboard().bodyProgress;
    final s = S.of(context);

    if (bodyProgress == null) return const SizedBox.shrink();

    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 1300),
      tween: Tween<double>(begin: 0, end: 1),
      builder: (context, double value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 50 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UserHomeSectionHeader(title: s.body_progress, onSeeAll: () {}),
          SizedBox(height: 16.h),
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: ColorsManager.cardBackground,
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: ColorsManager.cardShadow,
            ),
            child: Column(
              children: [
                _BodyProgressMetricRow(
                  label: s.current_weight,
                  value: '${bodyProgress.currentWeight} ${s.kg}',
                  change: bodyProgress.weightChange.toString(),
                  icon: Icons.monitor_weight_outlined,
                  color: ColorsManager.info,
                ),
                SizedBox(height: 16.h),
                _BodyProgressMetricRow(
                  label: s.body_fat,
                  value: '${bodyProgress.bodyFatChange}%',
                  change: bodyProgress.bodyFatChange.toString(),
                  icon: Icons.percent,
                  color: ColorsManager.warning,
                ),
                SizedBox(height: 16.h),
                _BodyProgressMetricRow(
                  label: s.muscle_mass,
                  value: '${bodyProgress.muscleMassChange} ${s.kg}',
                  change: bodyProgress.muscleMassChange.toString(),
                  icon: Icons.fitness_center,
                  color: ColorsManager.success,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BodyProgressMetricRow extends StatelessWidget {
  final String label;
  final String value;
  final String change;
  final IconData icon;
  final Color color;

  const _BodyProgressMetricRow({
    required this.label,
    required this.value,
    required this.change,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isPositive = change.startsWith('+');
    final changeColor = isPositive
        ? ColorsManager.success
        : ColorsManager.error;

    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(10.w),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Icon(icon, color: color, size: 24.sp),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: TextStyles.bodySmall),
              Text(value, style: TextStyles.font16PrimaryTextSemiBold),
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
          decoration: BoxDecoration(
            color: changeColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Text(
            change,
            style: TextStyles.bodySmall.copyWith(
              color: changeColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
