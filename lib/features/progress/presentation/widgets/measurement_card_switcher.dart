import 'package:carousel_slider/carousel_slider.dart';
import 'package:fitrix/core/common_ui/widgets/app_logger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/models/progress_models.dart';
import '../cubit/progress_cubit.dart';
import 'measurement_progress_card.dart';
import 'measurement_switcher/measurement_type_selector.dart';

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
  final CarouselSliderController _carouselController =
      CarouselSliderController();
  late int _currentPage;

  @override
  void initState() {
    super.initState();
    _currentPage = widget.selectedType.index;
  }

  @override
  void didUpdateWidget(MeasurementCardSwitcher oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedType != widget.selectedType) {
      setState(() => _currentPage = widget.selectedType.index);
      _animateToPage(_currentPage);
    }
  }

  void _animateToPage(int page) {
    _carouselController.animateToPage(
      page,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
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

    return Column(
      children: [
        MeasurementTypeSelector(
          currentPage: _currentPage,
          onSelected: (type) {
            setState(() => _currentPage = type.index);
            context.read<ProgressCubit>().switchCardType(type);
            _animateToPage(type.index);
          },
        ),
        SizedBox(height: 12.h),
        CarouselSlider(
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
              AppLogger.d('Page: $index, Reason: $reason');
              setState(() => _currentPage = index);
              context.read<ProgressCubit>().switchCardType(
                MeasurementCardType.values[index],
              );
            },
            initialPage: _currentPage,
          ),
        ),
      ],
    );
  }
}
