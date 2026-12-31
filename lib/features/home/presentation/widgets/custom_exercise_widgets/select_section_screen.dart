import 'package:fitrix/core/routing/routes.dart';
import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/features/exercises/presentation/cubit/sections_cubit.dart';
import 'package:fitrix/features/exercises/presentation/cubit/sections_state.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'select_section/select_section_error.dart';
import 'select_section/select_section_grid.dart';
import 'select_section/select_section_header.dart';
import 'select_section/select_section_loading.dart';

class SelectSectionScreen extends StatefulWidget {
  const SelectSectionScreen({super.key});

  @override
  State<SelectSectionScreen> createState() => _SelectSectionScreenState();
}

class _SelectSectionScreenState extends State<SelectSectionScreen> {
  @override
  void initState() {
    super.initState();
    context.read<SectionsCubit>().loadSections();
  }

  void _navigateToCreateExercise(String sectionId) {
    Navigator.pushNamed(
      context,
      Routes.createCustomExercise,
      arguments: sectionId,
    ).then((created) {
      if (created == true && mounted) {
        Navigator.pop(context, true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final primaryText = ColorsManager.getPrimaryText(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          S.of(context).select_section,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: primaryText,
          ),
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: primaryText),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: BlocBuilder<SectionsCubit, SectionsState>(
        builder: (context, state) {
          if (state is SectionsLoaded) {
            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SelectSectionHeader(),
                    SizedBox(height: 20.h),
                    SelectSectionGrid(
                      sections: state.sections,
                      onSectionTap: _navigateToCreateExercise,
                    ),
                  ],
                ),
              ),
            );
          }

          if (state is SectionsError) {
            return SelectSectionError(
              message: state.message,
              onRetry: () => context.read<SectionsCubit>().loadSections(),
            );
          }

          return const SelectSectionLoading();
        },
      ),
    );
  }
}
