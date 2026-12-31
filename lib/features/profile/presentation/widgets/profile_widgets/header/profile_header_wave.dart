import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'profile_header_painter.dart';

class ProfileHeaderWave extends StatefulWidget {
  final bool isDark;

  const ProfileHeaderWave({super.key, required this.isDark});

  @override
  State<ProfileHeaderWave> createState() => _ProfileHeaderWaveState();
}

class _ProfileHeaderWaveState extends State<ProfileHeaderWave>
    with SingleTickerProviderStateMixin {
  late final AnimationController _waveController;

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _waveController,
      builder: (context, child) {
        return CustomPaint(
          painter: ProfileHeaderPainter(
            animation: _waveController.value,
            isDark: widget.isDark,
          ),
          size: Size(double.infinity, 160.h),
        );
      },
    );
  }
}
