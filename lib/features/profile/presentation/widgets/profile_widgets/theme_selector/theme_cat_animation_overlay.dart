import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ThemeCatAnimationOverlay extends StatelessWidget {
  final String gifPath;
  final String text;

  const ThemeCatAnimationOverlay({
    super.key,
    required this.gifPath,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkSwitch = gifPath.contains('turn_off');

    return Positioned.fill(
      child: Container(
        color: (isDarkSwitch ? Colors.black : Colors.white).withValues(
          alpha: 0.95,
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20.r),
                child: Image.asset(
                  gifPath,
                  width: 250.w,
                  height: 250.h,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 24.h),
              Text(
                text,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isDarkSwitch ? Colors.white : Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
