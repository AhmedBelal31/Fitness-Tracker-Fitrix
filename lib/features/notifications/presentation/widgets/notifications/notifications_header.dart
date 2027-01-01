import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../core/common_ui/widgets/adaptive_back_button.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';

class NotificationsHeader extends StatelessWidget {
  const NotificationsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Container(
      height: 56.h,
      width: double.infinity,
      margin: EdgeInsets.symmetric(vertical: 20.h),
      child: Stack(
        children: [
          Positioned(
            left: 20.w,
            top: 0,
            bottom: 0,
            child: AdaptiveBackButton(
              isLoading: false,
              onPressed: () => Navigator.pop(context),
            ),
          ),
          Center(
            child: Text(
              s.notifications,
              style: GoogleFonts.aBeeZee(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: ColorsManager.getPrimaryText(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
