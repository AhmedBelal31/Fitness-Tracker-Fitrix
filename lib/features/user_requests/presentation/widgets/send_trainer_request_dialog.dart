import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../data/trainer.dart';
import '../cubit/user_requests_cubit.dart';

void showSendTrainerRequestDialog(BuildContext context, Trainer trainer) {
  final cubit = context.read<UserRequestsCubit>();
  showDialog<void>(
    context: context,
    builder: (dialogContext) => SendTrainerRequestDialog(
      trainer: trainer,
      onSend: (message) {
        cubit.sendRequest(trainer.id, message: message);
        Navigator.pop(dialogContext);
      },
    ),
  );
}

class SendTrainerRequestDialog extends StatefulWidget {
  final Trainer trainer;
  final ValueChanged<String?> onSend;

  const SendTrainerRequestDialog({
    super.key,
    required this.trainer,
    required this.onSend,
  });

  @override
  State<SendTrainerRequestDialog> createState() =>
      _SendTrainerRequestDialogState();
}

class _SendTrainerRequestDialogState extends State<SendTrainerRequestDialog> {
  final TextEditingController _messageController = TextEditingController();

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final trainer = widget.trainer;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return AlertDialog(
      backgroundColor: ColorsManager.getCardBackground(context),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
      title: Row(
        children: [
          CircleAvatar(
            radius: 20.r,
            backgroundColor: primaryGreen.withValues(alpha: 0.1),
            backgroundImage: trainer.image != null
                ? NetworkImage(trainer.image!)
                : null,
            child: trainer.image == null
                ? Icon(
                    Icons.fitness_center_rounded,
                    color: primaryGreen,
                    size: 20.sp,
                  )
                : null,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              s.sending_request_to(trainer.name),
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
            borderSide: BorderSide(color: primaryGreen, width: 2),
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
        ElevatedButton(
          onPressed: () {
            final text = _messageController.text.trim();
            widget.onSend(text.isEmpty ? null : text);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryGreen,
            foregroundColor: ColorsManager.whiteText,
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
          child: Text(s.send),
        ),
      ],
    );
  }
}
