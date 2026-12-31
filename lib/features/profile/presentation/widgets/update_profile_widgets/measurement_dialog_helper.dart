import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/theming/app_colors.dart';
import '../../../../../../generated/l10n.dart';

//   /// Show Body Fat Goal Dialog with Sliders
//   }) async {
//     double tempCurrent = currentValue.clamp(5.0, 50.0);
//     double tempGoal = goalValue.clamp(5.0, 50.0);
//
//     await showDialog(
//
//                       ColorsManager.warning.withValues(alpha: 0.1),
//                       Colors.white,
//                           Icons.donut_small,
//                         s.set_body_fat_goals,
//                         s.adjust_sliders_to_set_goals,
//                       _buildSliderSection(
//                       _buildSliderSection(
//                       _buildProgressPreview(
//                                 s.cancel,
//                                 onSave(tempCurrent, tempGoal);
//                                 Navigator.pop(context);
//                                 s.save,
//
//   /// Show Weight Dialog with Slider
//   }) async {
//     double tempWeight = currentValue.clamp(30.0, 200.0);
//
//     await showDialog(
//
//                         ? [ColorsManager.success.withValues(alpha: 0.1), Colors.white]
//                         : [ColorsManager.info.withValues(alpha: 0.1), Colors.white],
//                     // Top Section
//                         // Icon Header
//                                 (isGoal
//                                         ? ColorsManager.success
//                                         : ColorsManager.info)
//                                     .withValues(alpha: 0.15),
//                             isGoal ? Icons.flag : Icons.monitor_weight,
//                                 ? ColorsManager.success
//                                 : ColorsManager.info,
//
//                         // Title
//                           isGoal ? s.set_goal_weight : s.set_current_weight,
//                           s.adjust_slider_to_set_weight,
//
//                     // Middle Section - Weight Display
//                             (isGoal
//                                     ? ColorsManager.success
//                                     : ColorsManager.info)
//                                 .withValues(alpha: 0.1),
//                             tempWeight.toStringAsFixed(1),
//                                   ? ColorsManager.success
//                                   : ColorsManager.info,
//
//                     // Weight Slider
//                                 ? ColorsManager.success
//                                 : ColorsManager.info,
//                             inactiveTrackColor:
//                                 (isGoal
//                                         ? ColorsManager.success
//                                         : ColorsManager.info)
//                                     .withValues(alpha: 0.2),
//                                 ? ColorsManager.success
//                                 : ColorsManager.info,
//                             overlayColor:
//                                 (isGoal
//                                         ? ColorsManager.success
//                                         : ColorsManager.info)
//                                     .withValues(alpha: 0.2),
//
//                     // Info Box
//                             Icons.info_outline,
//                               isGoal
//                                   ? s.weight_goal_info
//                                   : s.weight_measurement_info,
//
//                     // Action Buttons
//                               s.cancel,
//                               onSave(tempWeight);
//                               Navigator.pop(context);
//                               s.save,
//
//   /// Show Height Dialog with Slider
//   }) async {
//     double tempHeight = currentValue.clamp(100.0, 250.0);
//
//     await showDialog(
//                 // constraints: BoxConstraints(maxHeight: 0.6.sh),
//                       ColorsManager.primaryGreen.withValues(alpha: 0.1),
//                       Colors.white,
//                       // Icon Header
//                           Icons.height,
//
//                       // Title
//                         s.set_your_height,
//                         s.adjust_slider_to_set_height,
//
//                       // Height Display
//                               tempHeight.toStringAsFixed(0),
//
//                       // Height Slider
//                                   .withValues(alpha: 0.2),
//                                   .withValues(alpha: 0.2),
//
//                       // Info Box
//                               Icons.info_outline,
//                                 s.height_measurement_info,
//
//                       // Action Buttons
//                                 s.cancel,
//                                 onSave(tempHeight);
//                                 Navigator.pop(context);
//                                 s.save,
//
//   /// Show Muscle Mass Goal Dialog with Sliders
//   }) async {
//     double tempCurrent = currentValue.clamp(10.0, 100.0);
//     double tempGoal = goalValue.clamp(10.0, 100.0);
//
//     await showDialog(
//
//                       ColorsManager.success.withValues(alpha: 0.1),
//                       Colors.white,
//                           Icons.fitness_center,
//                         s.set_muscle_mass_goals,
//                         s.adjust_sliders_to_set_goals,
//                       _buildSliderSection(
//                       _buildSliderSection(
//                       _buildProgressPreview(
//                                 s.cancel,
//                                 onSave(tempCurrent, tempGoal);
//                                 Navigator.pop(context);
//                                 s.save,
//
//   }) {
//
//     bool isMuscleMass = false,
//   }) {
//
//             isGaining ? Icons.trending_up : Icons.trending_down,
//                   isGaining
//                       ? (isMuscleMass ? s.gain_muscle : s.reduce_fat)
//                       : (isMuscleMass ? s.lose_muscle : s.increase_fat),
class MeasurementDialogHelper {
  static Future<void> showBodyFatDialog({
    required BuildContext context,
    required double currentValue,
    required double goalValue,
    required Function(double current, double goal) onSave,
  }) async {
    double tempCurrent = currentValue.clamp(5.0, 50.0);
    double tempGoal = goalValue.clamp(5.0, 50.0);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    await showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            final s = S.of(context);

            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24.r),
              ),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.8, end: 1.0),
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOut,
                builder: (context, scale, child) {
                  return Transform.scale(scale: scale, child: child);
                },
                child: Container(
                  constraints: BoxConstraints(maxHeight: 0.85.sh),
                  padding: EdgeInsets.all(24.w),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: isDark
                          ? [const Color(0xFF263238), const Color(0xFF37474F)]
                          : [
                              ColorsManager.warning.withValues(alpha: 0.1),
                              Colors.white,
                            ],
                    ),
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: EdgeInsets.all(16.w),
                          decoration: BoxDecoration(
                            color:
                                (isDark
                                        ? const Color(0xFFFFB74D)
                                        : ColorsManager.warning)
                                    .withValues(alpha: isDark ? 0.25 : 0.15),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.donut_small,
                            size: 48.sp,
                            color: isDark
                                ? const Color(0xFFFFB74D)
                                : ColorsManager.warning,
                          ),
                        ),
                        SizedBox(height: 20.h),
                        Text(
                          s.set_body_fat_goals,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: ColorsManager.getPrimaryText(context),
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          s.adjust_sliders_to_set_goals,
                          style: TextStyle(
                            fontSize: 14,
                            color: ColorsManager.getSecondaryText(context),
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 32.h),
                        _buildSliderSection(
                          context,
                          label: s.current_body_fat,
                          value: tempCurrent,
                          min: 5.0,
                          max: 50.0,
                          color: isDark
                              ? const Color(0xFFFFB74D)
                              : ColorsManager.warning,
                          onChanged: (value) =>
                              setState(() => tempCurrent = value),
                        ),
                        SizedBox(height: 24.h),
                        _buildSliderSection(
                          context,
                          label: s.goal_body_fat,
                          value: tempGoal,
                          min: 5.0,
                          max: 50.0,
                          color: isDark
                              ? const Color(0xFF4CAF50)
                              : ColorsManager.success,
                          onChanged: (value) =>
                              setState(() => tempGoal = value),
                        ),
                        SizedBox(height: 32.h),
                        _buildProgressPreview(
                          context,
                          current: tempCurrent,
                          goal: tempGoal,
                          s: s,
                        ),
                        SizedBox(height: 24.h),
                        _buildActionButtons(
                          context,
                          s,
                          onSave: () => onSave(tempCurrent, tempGoal),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  static Future<void> showHeightDialog({
    required BuildContext context,
    required double currentValue,
    required Function(double) onSave,
  }) async {
    double tempHeight = currentValue.clamp(100.0, 250.0);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    await showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            final s = S.of(context);
            final color = isDark
                ? const Color(0xFF66BB6A)
                : ColorsManager.primaryGreen;

            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24.r),
              ),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.8, end: 1.0),
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOut,
                builder: (context, scale, child) =>
                    Transform.scale(scale: scale, child: child),
                child: Container(
                  height: 0.7.sh,
                  padding: EdgeInsets.all(24.w),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: isDark
                          ? [const Color(0xFF263238), const Color(0xFF37474F)]
                          : [color.withValues(alpha: 0.1), Colors.white],
                    ),
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Container(
                            padding: EdgeInsets.all(16.w),
                            decoration: BoxDecoration(
                              color: color.withValues(
                                alpha: isDark ? 0.25 : 0.15,
                              ),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.height,
                              size: 48.sp,
                              color: color,
                            ),
                          ),
                          SizedBox(height: 20.h),
                          Text(
                            s.set_your_height,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: ColorsManager.getPrimaryText(context),
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            s.adjust_slider_to_set_height,
                            style: TextStyle(
                              fontSize: 14,
                              color: ColorsManager.getSecondaryText(context),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 24.w,
                          vertical: 16.h,
                        ),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: isDark ? 0.2 : 0.1),
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        child: Column(
                          children: [
                            Text(
                              tempHeight.toStringAsFixed(0),
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: color,
                              ),
                            ),
                            Text(
                              'cm',
                              style: TextStyle(
                                fontSize: 14,
                                color: ColorsManager.getSecondaryText(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '100 cm',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: ColorsManager.getSecondaryText(
                                    context,
                                  ),
                                ),
                              ),
                              Text(
                                '250 cm',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: ColorsManager.getSecondaryText(
                                    context,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8.h),
                          SliderTheme(
                            data: SliderThemeData(
                              activeTrackColor: color,
                              inactiveTrackColor: color.withValues(alpha: 0.2),
                              thumbColor: color,
                              overlayColor: color.withValues(alpha: 0.2),
                              trackHeight: 8.h,
                              thumbShape: RoundSliderThumbShape(
                                enabledThumbRadius: 12.r,
                              ),
                            ),
                            child: Slider(
                              value: tempHeight,
                              min: 100.0,
                              max: 250.0,
                              divisions: 150,
                              onChanged: (value) =>
                                  setState(() => tempHeight = value),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: EdgeInsets.all(12.w),
                        decoration: BoxDecoration(
                          color:
                              (isDark
                                      ? const Color(0xFF42A5F5)
                                      : ColorsManager.info)
                                  .withValues(alpha: isDark ? 0.2 : 0.1),
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color:
                                (isDark
                                        ? const Color(0xFF42A5F5)
                                        : ColorsManager.info)
                                    .withValues(alpha: 0.3),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.info_outline,
                              color: isDark
                                  ? const Color(0xFF42A5F5)
                                  : ColorsManager.info,
                              size: 20.sp,
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Text(
                                s.height_measurement_info,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: ColorsManager.getSecondaryText(
                                    context,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      _buildActionButtons(
                        context,
                        s,
                        onSave: () => onSave(tempHeight),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  static Future<void> showMuscleMassDialog({
    required BuildContext context,
    required double currentValue,
    required double goalValue,
    required Function(double current, double goal) onSave,
  }) async {
    double tempCurrent = currentValue.clamp(10.0, 100.0);
    double tempGoal = goalValue.clamp(10.0, 100.0);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    await showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            final s = S.of(context);
            final successColor = isDark
                ? const Color(0xFF4CAF50)
                : ColorsManager.success;

            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24.r),
              ),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.8, end: 1.0),
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOut,
                builder: (context, scale, child) =>
                    Transform.scale(scale: scale, child: child),
                child: Container(
                  constraints: BoxConstraints(maxHeight: 0.85.sh),
                  padding: EdgeInsets.all(24.w),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: isDark
                          ? [const Color(0xFF263238), const Color(0xFF37474F)]
                          : [successColor.withValues(alpha: 0.1), Colors.white],
                    ),
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: EdgeInsets.all(16.w),
                          decoration: BoxDecoration(
                            color: successColor.withValues(
                              alpha: isDark ? 0.25 : 0.15,
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.fitness_center,
                            size: 48.sp,
                            color: successColor,
                          ),
                        ),
                        SizedBox(height: 20.h),
                        Text(
                          s.set_muscle_mass_goals,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: ColorsManager.getPrimaryText(context),
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          s.adjust_sliders_to_set_goals,
                          style: TextStyle(
                            fontSize: 14,
                            color: ColorsManager.getSecondaryText(context),
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 32.h),
                        _buildSliderSection(
                          context,
                          label: s.current_muscle_mass,
                          value: tempCurrent,
                          min: 10.0,
                          max: 100.0,
                          color: isDark
                              ? const Color(0xFF42A5F5)
                              : ColorsManager.info,
                          onChanged: (value) =>
                              setState(() => tempCurrent = value),
                        ),
                        SizedBox(height: 24.h),
                        _buildSliderSection(
                          context,
                          label: s.goal_muscle_mass,
                          value: tempGoal,
                          min: 10.0,
                          max: 100.0,
                          color: successColor,
                          onChanged: (value) =>
                              setState(() => tempGoal = value),
                        ),
                        SizedBox(height: 32.h),
                        _buildProgressPreview(
                          context,
                          current: tempCurrent,
                          goal: tempGoal,
                          s: s,
                          isMuscleMass: true,
                        ),
                        SizedBox(height: 24.h),
                        _buildActionButtons(
                          context,
                          s,
                          onSave: () => onSave(tempCurrent, tempGoal),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  static Future<void> showWeightDialog({
    required BuildContext context,
    required double currentValue,
    required bool isGoal,
    required Function(double) onSave,
  }) async {
    double tempWeight = currentValue.clamp(30.0, 200.0);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    await showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            final s = S.of(context);
            final color = isGoal
                ? (isDark ? const Color(0xFF4CAF50) : ColorsManager.success)
                : (isDark ? const Color(0xFF42A5F5) : ColorsManager.info);

            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24.r),
              ),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.8, end: 1.0),
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOut,
                builder: (context, scale, child) =>
                    Transform.scale(scale: scale, child: child),
                child: Container(
                  height: 0.7.sh,
                  padding: EdgeInsets.all(24.w),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: isDark
                          ? [const Color(0xFF263238), const Color(0xFF37474F)]
                          : [color.withValues(alpha: 0.1), Colors.white],
                    ),
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Container(
                            padding: EdgeInsets.all(16.w),
                            decoration: BoxDecoration(
                              color: color.withValues(
                                alpha: isDark ? 0.25 : 0.15,
                              ),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              isGoal ? Icons.flag : Icons.monitor_weight,
                              size: 48.sp,
                              color: color,
                            ),
                          ),
                          SizedBox(height: 20.h),
                          Text(
                            isGoal ? s.set_goal_weight : s.set_current_weight,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: ColorsManager.getPrimaryText(context),
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            s.adjust_slider_to_set_weight,
                            style: TextStyle(
                              fontSize: 14,
                              color: ColorsManager.getSecondaryText(context),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 32.w,
                          vertical: 20.h,
                        ),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: isDark ? 0.2 : 0.1),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Column(
                          children: [
                            Text(
                              tempWeight.toStringAsFixed(1),
                              style: TextStyle(
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                                color: color,
                              ),
                            ),
                            Text(
                              'kg',
                              style: TextStyle(
                                fontSize: 16,
                                color: ColorsManager.getSecondaryText(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '30 kg',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: ColorsManager.getSecondaryText(
                                    context,
                                  ),
                                ),
                              ),
                              Text(
                                '200 kg',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: ColorsManager.getSecondaryText(
                                    context,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SliderTheme(
                            data: SliderThemeData(
                              activeTrackColor: color,
                              inactiveTrackColor: color.withValues(alpha: 0.2),
                              thumbColor: color,
                              overlayColor: color.withValues(alpha: 0.2),
                              trackHeight: 8.h,
                              thumbShape: RoundSliderThumbShape(
                                enabledThumbRadius: 12.r,
                              ),
                            ),
                            child: Slider(
                              value: tempWeight,
                              min: 30.0,
                              max: 200.0,
                              divisions: 1700,
                              onChanged: (value) =>
                                  setState(() => tempWeight = value),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: EdgeInsets.all(12.w),
                        decoration: BoxDecoration(
                          color:
                              (isDark
                                      ? const Color(0xFF42A5F5)
                                      : ColorsManager.info)
                                  .withValues(alpha: isDark ? 0.2 : 0.1),
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color:
                                (isDark
                                        ? const Color(0xFF42A5F5)
                                        : ColorsManager.info)
                                    .withValues(alpha: 0.3),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.info_outline,
                              color: isDark
                                  ? const Color(0xFF42A5F5)
                                  : ColorsManager.info,
                              size: 20.sp,
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Text(
                                isGoal
                                    ? s.weight_goal_info
                                    : s.weight_measurement_info,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: ColorsManager.getSecondaryText(
                                    context,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      _buildActionButtons(
                        context,
                        s,
                        onSave: () => onSave(tempWeight),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  static Widget _buildSliderSection(
    BuildContext context, {
    required String label,
    required double value,
    required double min,
    required double max,
    required Color color,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: ColorsManager.getPrimaryText(context),
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Text(
                '${value.toStringAsFixed(1)}${label.contains('Fat') ? '%' : 'kg'}',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        SliderTheme(
          data: SliderThemeData(
            activeTrackColor: color,
            inactiveTrackColor: color.withValues(alpha: 0.2),
            thumbColor: color,
            overlayColor: color.withValues(alpha: 0.2),
            trackHeight: 6.h,
            thumbShape: RoundSliderThumbShape(enabledThumbRadius: 10.r),
          ),
          child: Slider(
            value: value,
            min: min,
            max: max,
            divisions: ((max - min) * 10).toInt(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  static Widget _buildProgressPreview(
    BuildContext context, {
    required double current,
    required double goal,
    required S s,
    bool isMuscleMass = false,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final difference = (goal - current).abs();
    final isGaining = goal > current;
    final unit = isMuscleMass ? 'kg' : '%';

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: (isDark ? const Color(0xFF42A5F5) : ColorsManager.info)
            .withValues(alpha: isDark ? 0.2 : 0.1),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: (isDark ? const Color(0xFF42A5F5) : ColorsManager.info)
              .withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          Icon(
            isGaining ? Icons.trending_up : Icons.trending_down,
            color: isGaining
                ? (isDark ? const Color(0xFF4CAF50) : ColorsManager.success)
                : (isDark ? const Color(0xFFFFB74D) : ColorsManager.warning),
            size: 32.sp,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isGaining
                      ? (isMuscleMass ? s.gain_muscle : s.reduce_fat)
                      : (isMuscleMass ? s.lose_muscle : s.increase_fat),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: ColorsManager.getPrimaryText(context),
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  '${difference.toStringAsFixed(1)} $unit ${isGaining ? s.to_gain : s.to_lose}',
                  style: TextStyle(
                    fontSize: 12,
                    color: ColorsManager.getSecondaryText(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildActionButtons(
    BuildContext context,
    S s, {
    required VoidCallback onSave,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 14.h),
              side: BorderSide(
                color: isDark
                    ? ColorsManager.darkBorder
                    : ColorsManager.lightBorder,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            child: Text(
              s.cancel,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: ColorsManager.getPrimaryText(context),
              ),
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              onSave();
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 14.h),
              backgroundColor: ColorsManager.getPrimaryGreen(context),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            child: Text(
              s.save,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: isDark ? ColorsManager.darkScaffold : Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
