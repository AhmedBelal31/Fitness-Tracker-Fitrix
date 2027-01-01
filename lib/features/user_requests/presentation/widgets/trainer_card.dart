import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../data/trainer.dart';
import 'send_trainer_request_dialog.dart';
import 'trainer_card/trainer_action_button.dart';
import 'trainer_card/trainer_avatar.dart';
import 'trainer_card/trainer_info_section.dart';

class TrainerCard extends StatelessWidget {
  final Trainer trainer;

  const TrainerCard({super.key, required this.trainer});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        color: ColorsManager.getCardBackground(context),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: trainer.hasRequestPending
              ? ColorsManager.warning.withValues(alpha: 0.3)
              : primaryGreen.withValues(alpha: 0.15),
          width: 1.5,
        ),
        boxShadow: isDark
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ]
            : ColorsManager.cardShadow,
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              children: [
                TrainerAvatar(trainer: trainer),
                SizedBox(width: 16.w),
                Expanded(child: TrainerInfoSection(trainer: trainer)),
              ],
            ),
          ),
          Container(
            height: 1.h,
            margin: EdgeInsets.symmetric(horizontal: 16.w),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  primaryGreen.withValues(alpha: isDark ? 0.2 : 0.15),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16.w),
            child: SizedBox(
              width: double.infinity,
              child: TrainerActionButton(
                trainer: trainer,
                onSendRequest: () =>
                    showSendTrainerRequestDialog(context, trainer),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
