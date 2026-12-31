import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';

class SectionAppBarTitle extends StatelessWidget {
  final String sectionName;
  final bool isAddingToWorkout;
  final bool isDark;

  const SectionAppBarTitle({
    super.key,
    required this.sectionName,
    required this.isAddingToWorkout,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 15 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Text(
        isAddingToWorkout ? '${s.add_exercise} - $sectionName' : sectionName,
        style: GoogleFonts.aBeeZee(
          fontSize: 20.sp,
          fontWeight: FontWeight.bold,
          color: isDark
              ? ColorsManager.darkScaffold.withValues(alpha: .7)
              : Colors.white,
          shadows: [
            Shadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
