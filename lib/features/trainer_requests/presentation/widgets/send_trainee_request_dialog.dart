import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../data/models/trainee_request_model.dart';
import '../cubit/trainer_requests_cubit.dart';

void showSendTraineeRequestDialog(BuildContext context, Trainee trainee) {
  final cubit = context.read<TrainerRequestsCubit>();
  showDialog<void>(
    context: context,
    builder: (dialogContext) => SendTraineeRequestDialog(
      trainee: trainee,
      onSend: (message) {
        cubit.sendRequest(trainee.id, message: message);
        Navigator.pop(dialogContext);
      },
    ),
  );
}

class SendTraineeRequestDialog extends StatefulWidget {
  final Trainee trainee;
  final ValueChanged<String?> onSend;

  const SendTraineeRequestDialog({
    super.key,
    required this.trainee,
    required this.onSend,
  });

  @override
  State<SendTraineeRequestDialog> createState() =>
      _SendTraineeRequestDialogState();
}

class _SendTraineeRequestDialogState extends State<SendTraineeRequestDialog> {
  final TextEditingController _messageController = TextEditingController();

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final trainee = widget.trainee;

    return AlertDialog(
      backgroundColor: ColorsManager.getCardBackground(context),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
      title: Row(
        children: [
          CircleAvatar(
            radius: 20.r,
            backgroundColor: ColorsManager.getPrimaryGreen(
              context,
            ).withValues(alpha: 0.1),
            backgroundImage: trainee.image != null
                ? NetworkImage(trainee.image!)
                : null,
            child: trainee.image == null
                ? Icon(
                    Icons.person_rounded,
                    color: ColorsManager.getPrimaryGreen(context),
                    size: 20.sp,
                  )
                : null,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              s.sending_invitation_to(trainee.name),
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
                color: ColorsManager.getPrimaryText(context),
              ),
            ),
          ),
        ],
      ),
      content: TextField(
        controller: _messageController,
        maxLines: 4,
        style: TextStyle(color: ColorsManager.getPrimaryText(context)),
        decoration: InputDecoration(
          hintText: s.add_message_optional,
          hintStyle: TextStyle(color: ColorsManager.getSecondaryText(context)),
          fillColor: ColorsManager.getInputBackground(context),
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide(
              color: ColorsManager.getPrimaryGreen(context),
              width: 2,
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            s.cancel,
            style: TextStyle(
              color: ColorsManager.getSecondaryText(context),
              fontSize: 14.sp,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [ColorsManager.darkGreen, ColorsManager.secondaryGreen],
            ),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: ElevatedButton(
            onPressed: () {
              final text = _messageController.text.trim();
              widget.onSend(text.isEmpty ? null : text);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              foregroundColor: ColorsManager.whiteText,
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
              elevation: 0,
              shadowColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            child: Text(s.send),
          ),
        ),
      ],
    );
  }
}
