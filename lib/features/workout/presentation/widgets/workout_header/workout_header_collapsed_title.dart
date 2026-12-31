import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../generated/l10n.dart';

class WorkoutHeaderCollapsedTitle extends StatelessWidget {
  final double progress;

  const WorkoutHeaderCollapsedTitle({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: MediaQuery.of(context).padding.top,
      left: 0,
      right: 0,
      bottom: 0,
      child: Opacity(
        opacity: math.min(1.0, (progress - 0.5) * 2).clamp(0.0, 1.0),
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 60.w),
            child: Text(
              S.of(context).workout_details,
              style: GoogleFonts.aBeeZee(
                fontSize: 20.sp,
                color: Colors.black.withValues(alpha: .8),
                fontWeight: FontWeight.bold,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
