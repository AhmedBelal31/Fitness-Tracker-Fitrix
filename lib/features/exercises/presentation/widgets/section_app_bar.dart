import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import 'section_app_bar/section_app_bar_back_button.dart';
import 'section_app_bar/section_app_bar_background.dart';
import 'section_app_bar/section_app_bar_title.dart';

class SectionAppBar extends StatefulWidget {
  final String sectionName;
  final bool isAddingToWorkout;
  final TickerProvider vsync;

  const SectionAppBar({
    super.key,
    required this.sectionName,
    required this.isAddingToWorkout,
    required this.vsync,
  });

  @override
  State<SectionAppBar> createState() => _SectionAppBarState();
}

class _SectionAppBarState extends State<SectionAppBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _waveController;

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SliverAppBar(
      expandedHeight: 240.h,
      pinned: true,
      backgroundColor: ColorsManager.getPrimaryGreen(context),
      leading: SectionAppBarBackButton(isDark: isDark),
      flexibleSpace: FlexibleSpaceBar(
        title: SectionAppBarTitle(
          sectionName: widget.sectionName,
          isAddingToWorkout: widget.isAddingToWorkout,
          isDark: isDark,
        ),
        titlePadding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 16.h),
        background: SectionAppBarBackground(
          sectionName: widget.sectionName,
          isAddingToWorkout: widget.isAddingToWorkout,
          isDark: isDark,
          waveAnimation: _waveController,
        ),
      ),
    );
  }
}
