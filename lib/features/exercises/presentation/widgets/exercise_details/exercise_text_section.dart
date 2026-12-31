import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../exercise_details_widgets/animated_card_wrapper.dart';
import '../exercise_details_widgets/info_card.dart';
import '../exercise_details_widgets/section_title.dart';

class ExerciseTextSection extends StatelessWidget {
  final String title;
  final String? content;
  final AnimationController controller;
  final int index;

  const ExerciseTextSection({
    super.key,
    required this.title,
    required this.content,
    required this.controller,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    if (content == null) return const SizedBox.shrink();

    return AnimatedCardWrapper(
      controller: controller,
      index: index,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(title: title),
          SizedBox(height: 12.h),
          InfoCard(content: content!),
          SizedBox(height: 24.h),
        ],
      ),
    );
  }
}
