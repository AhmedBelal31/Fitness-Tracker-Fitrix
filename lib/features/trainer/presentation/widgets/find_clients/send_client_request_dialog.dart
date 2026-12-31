import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/features/trainer/data/models/user_dto.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SendClientRequestDialog extends StatefulWidget {
  final UserDto user;
  final ValueChanged<String?> onSend;

  const SendClientRequestDialog({
    super.key,
    required this.user,
    required this.onSend,
  });

  @override
  State<SendClientRequestDialog> createState() =>
      _SendClientRequestDialogState();
}

class _SendClientRequestDialogState extends State<SendClientRequestDialog> {
  final TextEditingController _messageController = TextEditingController();

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final userName = '${widget.user.firstName} ${widget.user.lastName}'.trim();
    final displayName = userName.isNotEmpty ? userName : widget.user.email;

    return AlertDialog(
      title: Text(s.send_request),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Send request to $displayName?',
            style: TextStyle(fontSize: 14.sp),
          ),
          SizedBox(height: 16.h),
          TextField(
            controller: _messageController,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: s.add_message_optional,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(s.cancel),
        ),
        ElevatedButton(
          onPressed: () {
            final message = _messageController.text.trim();
            Navigator.pop(context);
            widget.onSend(message.isEmpty ? null : message);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: ColorsManager.getPrimaryGreen(context),
          ),
          child: Text(s.send),
        ),
      ],
    );
  }
}
