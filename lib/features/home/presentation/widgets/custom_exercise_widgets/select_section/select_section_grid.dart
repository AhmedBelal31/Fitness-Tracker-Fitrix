import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../section_selection_card.dart';

class SelectSectionGrid extends StatelessWidget {
  final List sections;
  final ValueChanged<String> onSectionTap;

  const SelectSectionGrid({
    super.key,
    required this.sections,
    required this.onSectionTap,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12.w,
        mainAxisSpacing: 12.h,
        childAspectRatio: 1.0,
      ),
      itemCount: sections.length,
      itemBuilder: (context, index) {
        final delay = index * 80;
        final section = sections[index];

        return TweenAnimationBuilder<double>(
          key: ValueKey('section_$index'),
          duration: Duration(milliseconds: 600 + delay),
          tween: Tween<double>(begin: 0, end: 1),
          curve: Curves.easeOutBack,
          builder: (context, value, child) {
            return Transform.scale(
              scale: 0.8 + (0.2 * value),
              child: Opacity(
                opacity: value.clamp(0.0, 1.0),
                child: Transform.translate(
                  offset: Offset(
                    (index % 2 == 0 ? -30 : 30) * (1 - value),
                    40 * (1 - value),
                  ),
                  child: child,
                ),
              ),
            );
          },
          child: SectionSelectionCard(
            section: section,
            onTap: () {
              HapticFeedback.lightImpact();
              onSectionTap(section.id);
            },
          ),
        );
      },
    );
  }
}
