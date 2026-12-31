import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../../../core/theming/app_colors.dart';

class ChangePasswordHeaderPainter extends CustomPainter {
  final double animation;
  final bool isDark;

  const ChangePasswordHeaderPainter({
    required this.animation,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final color = isDark ? ColorsManager.darkScaffold : ColorsManager.white;
    final paint = Paint()
      ..color = color.withValues(alpha: 0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    for (int i = 0; i < 2; i++) {
      final path = Path();
      final offset = animation * size.width;
      for (double x = -size.width; x < size.width * 2; x += 10) {
        final y =
            size.height * 0.5 + math.sin((x + offset) / 40 + (i * 0.5)) * 15;
        if (x == -size.width) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant ChangePasswordHeaderPainter oldDelegate) =>
      animation != oldDelegate.animation;
}

class ChangePasswordAnimatedItem extends StatelessWidget {
  final AnimationController controller;
  final int index;
  final Widget child;

  const ChangePasswordAnimatedItem({
    super.key,
    required this.controller,
    required this.index,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final delay = (index * 0.08).clamp(0.0, 0.7);
    final end = (delay + 0.3).clamp(delay + 0.1, 1.0);
    final animation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: controller,
        curve: Interval(delay, end, curve: Curves.easeOut),
      ),
    );

    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.3),
          end: Offset.zero,
        ).animate(animation),
        child: child,
      ),
    );
  }
}
