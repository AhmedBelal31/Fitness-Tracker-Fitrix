import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../generated/l10n.dart';
import '../../../exercises/presentation/cubit/sections_cubit.dart';
import '../../../exercises/presentation/cubit/sections_state.dart';
import 'add_exercise_sheet/add_exercise_sheet_error.dart';
import 'add_exercise_sheet/exercise_section_card.dart';

class AddExerciseBottomSheet extends StatelessWidget {
  final String workoutId;
  final VoidCallback onExerciseAdded;

  const AddExerciseBottomSheet({
    super.key,
    required this.workoutId,
    required this.onExerciseAdded,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final primaryText = ColorsManager.getPrimaryText(context);

    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return Column(
          children: [
            Container(
              margin: EdgeInsets.only(top: 12.h),
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: ColorsManager.getSecondaryText(context),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    s.add_exercise,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: primaryText,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.close, color: primaryText),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            Expanded(
              child: BlocBuilder<SectionsCubit, SectionsState>(
                builder: (context, state) {
                  if (state is SectionsLoading) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: ColorsManager.getPrimaryGreen(context),
                      ),
                    );
                  }
                  if (state is SectionsLoaded) {
                    return GridView.builder(
                      controller: scrollController,
                      padding: EdgeInsets.all(20.w),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12.w,
                        mainAxisSpacing: 12.h,
                        childAspectRatio: 1.1,
                      ),
                      itemCount: state.sections.length,
                      itemBuilder: (context, index) => ExerciseSectionCard(
                        section: state.sections[index],
                        workoutId: workoutId,
                        onExerciseAdded: onExerciseAdded,
                        index: index,
                      ),
                    );
                  }
                  if (state is SectionsError) {
                    return AddExerciseSheetError(
                      message: state.message,
                      onRetry: () =>
                          context.read<SectionsCubit>().loadSections(),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
