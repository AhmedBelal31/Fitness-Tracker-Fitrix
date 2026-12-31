import 'package:fitrix/core/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../exercises/presentation/widgets/section_card.dart';

class HomeSectionsGrid extends StatelessWidget {
  final List sections;

  const HomeSectionsGrid({super.key, required this.sections});

  @override
  Widget build(BuildContext context) {
    final itemCount = sections.length > 6 ? 6 : sections.length;

    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 600),
      tween: Tween<double>(begin: 0, end: 1),
      curve: Curves.easeOutCubic,
      builder: (_, gridValue, child) => Opacity(
        opacity: gridValue.clamp(0.0, 1.0),
        child: Transform.translate(
          offset: Offset(0, 20 * (1 - gridValue)),
          child: child,
        ),
      ),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12.w,
          mainAxisSpacing: 12.h,
          childAspectRatio: 0.85,
        ),
        itemCount: itemCount,
        itemBuilder: (context, index) {
          return TweenAnimationBuilder<double>(
            key: ValueKey('section_$index'),
            duration: Duration(milliseconds: 700 + (index * 100)),
            tween: Tween<double>(begin: 0, end: 1),
            curve: Curves.easeOutBack,
            builder: (_, value, child) {
              final clamped = value.clamp(0.0, 1.0);
              return Transform.scale(
                scale: 0.7 + (0.3 * clamped),
                child: Opacity(
                  opacity: clamped,
                  child: Transform.translate(
                    offset: Offset(
                      (index % 2 == 0 ? -50 : 50) * (1 - clamped),
                      60 * (1 - clamped),
                    ),
                    child: Transform.rotate(
                      angle: (1 - clamped) * 0.15,
                      child: child,
                    ),
                  ),
                ),
              );
            },
            child: SectionCard(
              section: sections[index],
              onTap: () {
                HapticFeedback.lightImpact();
                Navigator.pushNamed(
                  context,
                  Routes.sectionExercises,
                  arguments: sections[index],
                );
              },
            ),
          );
        },
      ),
    );
  }
}
