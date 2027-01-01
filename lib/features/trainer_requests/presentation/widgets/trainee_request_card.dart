import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/models/trainee_request_model.dart';
import '../cubit/trainer_requests_cubit.dart';
import 'trainee_request_card/trainee_request_actions.dart';
import 'trainee_request_card/trainee_request_header.dart';
import 'trainee_request_card/trainee_request_message.dart';

class TraineeRequestCard extends StatelessWidget {
  final TraineeRequest request;

  const TraineeRequestCard({super.key, required this.request});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hasMessage = request.message != null && request.message!.isNotEmpty;

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: ColorsManager.getCardBackground(context),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: ColorsManager.warningYellow.withValues(alpha: 0.3),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TraineeRequestHeader(request: request),
          if (hasMessage) ...[
            SizedBox(height: 16.h),
            TraineeRequestMessage(message: request.message!),
          ],
          SizedBox(height: 16.h),
          Container(
            height: 1.h,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  ColorsManager.getPrimaryGreen(
                    context,
                  ).withValues(alpha: 0.15),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          SizedBox(height: 16.h),
          TraineeRequestActions(
            onAccept: () =>
                context.read<TrainerRequestsCubit>().acceptRequest(request.id),
            onReject: () =>
                context.read<TrainerRequestsCubit>().rejectRequest(request.id),
          ),
        ],
      ),
    );
  }
}
