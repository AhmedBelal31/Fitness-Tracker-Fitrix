import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/core/theming/styles.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TrainerWorkoutsFilterChips extends StatelessWidget {
  final String selectedFilter;
  final ValueChanged<String> onSelected;

  const TrainerWorkoutsFilterChips({
    super.key,
    required this.selectedFilter,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final options = [
      (s.all, 'all'),
      (s.today, 'today'),
      (s.this_week, 'week'),
      (s.this_month, 'month'),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < options.length; i++) ...[
            if (i > 0) SizedBox(width: 8.w),
            FilterChip(
              label: Text(options[i].$1),
              selected: selectedFilter == options[i].$2,
              onSelected: (_) => onSelected(options[i].$2),
              backgroundColor: ColorsManager.cardBackground,
              selectedColor: ColorsManager.primaryGreen,
              labelStyle: TextStyles.bodyMedium.copyWith(
                color: selectedFilter == options[i].$2
                    ? ColorsManager.whiteText
                    : ColorsManager.primaryText,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
