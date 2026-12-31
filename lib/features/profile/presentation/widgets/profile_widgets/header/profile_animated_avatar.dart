import 'dart:math' as math;

import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileAnimatedAvatar extends StatefulWidget {
  final String firstName;
  final String lastName;
  final bool isDark;

  const ProfileAnimatedAvatar({
    super.key,
    required this.firstName,
    required this.lastName,
    required this.isDark,
  });

  @override
  State<ProfileAnimatedAvatar> createState() => _ProfileAnimatedAvatarState();
}

class _ProfileAnimatedAvatarState extends State<ProfileAnimatedAvatar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _rotationController;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final surfaceColor = widget.isDark
        ? ColorsManager.darkScaffold
        : Colors.white;
    final firstInitial = widget.firstName.isNotEmpty
        ? widget.firstName[0]
        : 'F';
    final lastInitial = widget.lastName.isNotEmpty ? widget.lastName[0] : 'R';

    return Stack(
      alignment: Alignment.center,
      children: [
        AnimatedBuilder(
          animation: _rotationController,
          builder: (context, child) {
            return Transform.rotate(
              angle: _rotationController.value * 2 * math.pi,
              child: child,
            );
          },
          child: Container(
            width: 70.w,
            height: 70.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: surfaceColor.withValues(alpha: 0.3),
                width: 1.5,
              ),
            ),
          ),
        ),
        Container(
          width: 60.w,
          height: 60.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: surfaceColor,
            border: Border.all(color: surfaceColor, width: 3),
            boxShadow: [
              BoxShadow(
                color: surfaceColor.withValues(alpha: 0.4),
                blurRadius: 12,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Center(
            child: Text(
              '$firstInitial.$lastInitial',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: ColorsManager.getPrimaryGreen(context),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
