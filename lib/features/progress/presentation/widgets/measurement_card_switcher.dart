import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitrix/generated/l10n.dart';
import '../../../../core/theming/app_colors.dart';
import '../../data/models/progress_models.dart';
import '../cubit/progress_cubit.dart';
import 'measurement_progress_card.dart';

//
//
//   State<MeasurementCardSwitcher> createState() =>
//       _MeasurementCardSwitcherState();
//
// class _MeasurementCardSwitcherState extends State<MeasurementCardSwitcher> {
//
//     _currentPage = widget.selectedType.index;
//     _pageController = PageController(
//
//       _pageController.animateToPage(
//         widget.selectedType.index,
//
//     _pageController.dispose();
//
//         _buildPageIndicator(),
//         _buildPageView(),
//
//         }).toList(),
//
//       Icons.monitor_weight_outlined,
//       Icons.water_drop_outlined,
//       Icons.fitness_center_outlined,
//
//           context.read<ProgressCubit>().switchCardType(type);
//           _pageController.animateToPage(
//             type.index,
//                 icons[type.index],
//                     ? ColorsManager.whiteText
//                     : ColorsManager.secondaryText,
//                   labels[type.index],
//                         ? ColorsManager.whiteText
//                         : ColorsManager.secondaryText,
//
//           context.read<ProgressCubit>().switchCardType(type);
//               double value = 1.0;
//                 value = _pageController.page! - index;
//                 value = (1 - (value.abs() * 0.15)).clamp(0.85, 1.0);
//

//
//
//   State<MeasurementCardSwitcher> createState() =>
//       _MeasurementCardSwitcherState();
//
// class _MeasurementCardSwitcherState extends State<MeasurementCardSwitcher> {
//   int _currentPage = 0;
//   Timer? _autoScrollTimer;
//   bool _isAutoScrolling = false; // ✅ Track if auto-scrolling
//
//
//     _currentPage = widget.selectedType.index;
//     _pageController = PageController(
//
//     _startAutoScroll();
//
//         _currentPage = widget.selectedType.index;
//
//       _pageController.animateToPage(
//         widget.selectedType.index,
//
//     _stopAutoScroll();
//     _pageController.dispose();
//
//     _autoScrollTimer = Timer.periodic(_autoScrollDuration, (timer) {
//         _isAutoScrolling = true; // ✅ Mark as auto-scrolling
//
//
//
//         _pageController
//             .animateToPage(
//               nextPage,
//             .then((_) {
//               // ✅ Reset flag after animation completes
//               _isAutoScrolling = false;
//
//     _autoScrollTimer?.cancel();
//     _autoScrollTimer = null;
//
//     _stopAutoScroll();
//     _startAutoScroll();
//
//         _buildPageIndicator(),
//         _buildPageView(),
//
//         }).toList(),
//
//       Icons.monitor_weight_outlined,
//       Icons.water_drop_outlined,
//       Icons.fitness_center_outlined,
//
//           // ✅ Only reset when user manually taps
//           _resetAutoScroll();
//
//           context.read<ProgressCubit>().switchCardType(type);
//
//             _currentPage = type.index;
//
//           _pageController.animateToPage(
//             type.index,
//                 icons[type.index],
//                     ? ColorsManager.whiteText
//                     : ColorsManager.secondaryText,
//                   labels[type.index],
//                         ? ColorsManager.whiteText
//                         : ColorsManager.secondaryText,
//
//
//             _currentPage = index;
//
//           context.read<ProgressCubit>().switchCardType(type);
//
//           // ✅ Only reset timer if user manually swiped (not auto-scrolling)
//             _resetAutoScroll();
//               double value = 1.0;
//                 value = _pageController.page! - index;
//                 value = (1 - (value.abs() * 0.15)).clamp(0.85, 1.0);
//

import 'package:carousel_slider/carousel_slider.dart';

class MeasurementCardSwitcher extends StatefulWidget {
  final MeasurementCardsResponse cards;
  final MeasurementCardType selectedType;

  const MeasurementCardSwitcher({
    super.key,
    required this.cards,
    required this.selectedType,
  });

  @override
  State<MeasurementCardSwitcher> createState() =>
      _MeasurementCardSwitcherState();
}

class _MeasurementCardSwitcherState extends State<MeasurementCardSwitcher> {
  late CarouselSliderController _carouselController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _carouselController = CarouselSliderController();
    _currentPage = widget.selectedType.index;
  }

  @override
  void didUpdateWidget(MeasurementCardSwitcher oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedType != widget.selectedType) {
      setState(() {
        _currentPage = widget.selectedType.index;
      });
      _carouselController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildPageIndicator(),
        SizedBox(height: 12.h),
        _buildCarousel(),
      ],
    );
  }

  Widget _buildPageIndicator() {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: isDark ? ColorsManager.darkBorder : ColorsManager.lightBorder,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withValues(alpha: 0.3)
                : Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: MeasurementCardType.values.map((type) {
          return _buildIndicatorChip(type, s);
        }).toList(),
      ),
    );
  }

  Widget _buildIndicatorChip(MeasurementCardType type, S s) {
    final isSelected = _currentPage == type.index;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final labels = [s.weight, s.body_fat, s.muscle_mass];
    final icons = [
      Icons.monitor_weight_outlined,
      Icons.water_drop_outlined,
      Icons.fitness_center_outlined,
    ];

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() => _currentPage = type.index);
          context.read<ProgressCubit>().switchCardType(type);
          _carouselController.animateToPage(
            type.index,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
          );
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          margin: EdgeInsets.symmetric(horizontal: 2.w),
          padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 6.w),
          decoration: BoxDecoration(
            gradient: isSelected
                ? (isDark
                      ? LinearGradient(
                          colors: [
                            ColorsManager.darkPrimaryGreen,
                            ColorsManager.darkSecondaryGreen,
                          ],
                        )
                      : ColorsManager.primaryGradient)
                : null,
            color: isSelected
                ? null
                : (isDark
                      ? ColorsManager.darkInputBackground
                      : Colors.transparent),
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icons[type.index],
                size: 16.sp,
                color: isSelected
                    ? (isDark ? ColorsManager.darkScaffold : Colors.white)
                    : (isDark ? Colors.white : ColorsManager.secondaryText),
              ),
              SizedBox(width: 4.w),
              Flexible(
                child: Text(
                  labels[type.index],
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: isSelected
                        ? (isDark ? ColorsManager.darkScaffold : Colors.white)
                        : (isDark ? Colors.white : ColorsManager.secondaryText),
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCarousel() {
    final items = [
      MeasurementProgressCard(
        cards: widget.cards,
        type: MeasurementCardType.weight,
        key: const ValueKey('weight'),
      ),
      MeasurementProgressCard(
        cards: widget.cards,
        type: MeasurementCardType.bodyFat,
        key: const ValueKey('bodyFat'),
      ),
      MeasurementProgressCard(
        cards: widget.cards,
        type: MeasurementCardType.muscleMass,
        key: const ValueKey('muscleMass'),
      ),
    ];

    return CarouselSlider(
      carouselController: _carouselController,
      items: items,
      options: CarouselOptions(
        height: 180.h,
        viewportFraction: 0.82,
        enlargeCenterPage: true,
        enlargeFactor: 0.15,
        enableInfiniteScroll: true,
        autoPlay: true,
        autoPlayInterval: const Duration(seconds: 5),
        autoPlayAnimationDuration: const Duration(milliseconds: 800),
        autoPlayCurve: Curves.easeInOut,
        pauseAutoPlayOnTouch: true,
        onPageChanged: (index, reason) {
          debugPrint('🎠 Page: $index, Reason: $reason');

          setState(() {
            _currentPage = index;
          });

          final type = MeasurementCardType.values[index];
          context.read<ProgressCubit>().switchCardType(type);
        },
        initialPage: _currentPage,
      ),
    );
  }
}
