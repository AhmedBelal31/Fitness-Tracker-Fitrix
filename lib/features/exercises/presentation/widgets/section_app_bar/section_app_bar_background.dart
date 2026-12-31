import 'package:flutter/material.dart';
import '../../../../../core/theming/app_colors.dart';
import 'section_app_bar_content.dart';
import 'section_app_bar_floating_shapes.dart';
import 'section_app_bar_painter.dart';
import 'section_app_bar_particles.dart';

class SectionAppBarBackground extends StatelessWidget {
  final String sectionName;
  final bool isAddingToWorkout;
  final bool isDark;
  final Animation<double> waveAnimation;

  const SectionAppBarBackground({
    super.key,
    required this.sectionName,
    required this.isAddingToWorkout,
    required this.isDark,
    required this.waveAnimation,
  });

  @override
  Widget build(BuildContext context) {
    final gradientColors = isDark
        ? [
            ColorsManager.darkPrimaryGreen,
            ColorsManager.darkSecondaryGreen,
            ColorsManager.darkPrimaryGreen.withValues(alpha: 0.8),
          ]
        : [
            ColorsManager.primaryGreen,
            ColorsManager.secondaryGreen,
            ColorsManager.primaryGreen.withValues(alpha: 0.8),
          ];

    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: gradientColors,
              stops: const [0.0, 0.5, 1.0],
            ),
          ),
        ),
        Positioned.fill(
          child: AnimatedBuilder(
            animation: waveAnimation,
            builder: (context, child) => CustomPaint(
              painter: SectionAppBarPainter(
                isDark: isDark,
                animation: waveAnimation.value,
              ),
            ),
          ),
        ),
        SectionAppBarFloatingShapes(isDark: isDark),
        SectionAppBarParticles(isDark: isDark),
        SectionAppBarContent(
          sectionName: sectionName,
          isAddingToWorkout: isAddingToWorkout,
          isDark: isDark,
        ),
      ],
    );
  }
}
