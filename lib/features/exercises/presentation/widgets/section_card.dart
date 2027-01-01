import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'section_card/section_card_content.dart';
import 'section_card/section_card_pattern_painter.dart';

class SectionCard extends StatefulWidget {
  final dynamic section;
  final VoidCallback onTap;

  const SectionCard({super.key, required this.section, required this.onTap});

  @override
  State<SectionCard> createState() => _SectionCardState();
}

class _SectionCardState extends State<SectionCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(20.r),
        child: Container(
          decoration: BoxDecoration(
            color: isDark ? ColorsManager.darkSurface : Colors.white,
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(
              color: isDark
                  ? ColorsManager.darkBorder.withValues(alpha: 0.3)
                  : ColorsManager.lightBorder.withValues(alpha: 0.5),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: isDark
                    ? Colors.black.withValues(alpha: 0.4)
                    : primaryGreen.withValues(alpha: 0.08),
                blurRadius: isDark ? 12 : 20,
                offset: Offset(0, isDark ? 4 : 8),
                spreadRadius: isDark ? 0 : -2,
              ),
              if (isDark)
                BoxShadow(
                  color: ColorsManager.darkPrimaryGreen.withValues(alpha: 0.1),
                  blurRadius: 20,
                ),
            ],
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20.r),
                  child: AnimatedBuilder(
                    animation: _animationController,
                    builder: (_, _) => CustomPaint(
                      painter: SectionCardPatternPainter(
                        isDark: isDark,
                        color: primaryGreen,
                        animation: _animationController.value,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: -20,
                right: -20,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        primaryGreen.withValues(alpha: isDark ? 0.15 : 0.08),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              SectionCardContent(section: widget.section),
            ],
          ),
        ),
      ),
    );
  }
}
