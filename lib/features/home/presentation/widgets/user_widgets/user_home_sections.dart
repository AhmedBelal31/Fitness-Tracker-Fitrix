import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../exercises/presentation/cubit/sections_cubit.dart';
import '../../../../exercises/presentation/cubit/sections_state.dart';
import 'sections/home_sections_error_card.dart';
import 'sections/home_sections_grid.dart';
import 'sections/home_sections_loading_grid.dart';
import 'user_home_section_header.dart';

class UserHomeSections extends StatelessWidget {
  const UserHomeSections({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 800),
      tween: Tween<double>(begin: 0, end: 1),
      curve: Curves.easeOutCubic,
      builder: (_, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, 30 * (1 - value)),
          child: child,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UserHomeSectionHeader(title: s.workout_sections),
          SizedBox(height: 16.h),
          BlocBuilder<SectionsCubit, SectionsState>(
            builder: (context, state) {
              if (state is SectionsLoaded) {
                return HomeSectionsGrid(sections: state.sections);
              }
              if (state is SectionsError) {
                return HomeSectionsErrorCard(
                  message: state.message,
                  onRetry: () => context.read<SectionsCubit>().loadSections(),
                );
              }
              return const HomeSectionsLoadingGrid();
            },
          ),
        ],
      ),
    );
  }
}
