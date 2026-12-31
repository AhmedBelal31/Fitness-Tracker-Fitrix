import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/features/progress/data/models/progress_models.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';

class MeasurementCardData {
  final String title;
  final IconData icon;
  final LinearGradient gradient;
  final double firstValue;
  final double lastValue;
  final double? goal;
  final double change;
  final String unit;
  final bool isPositiveGood;

  const MeasurementCardData({
    required this.title,
    required this.icon,
    required this.gradient,
    required this.firstValue,
    required this.lastValue,
    required this.goal,
    required this.change,
    required this.unit,
    required this.isPositiveGood,
  });

  bool get isGoodChange => isPositiveGood ? change > 0 : change < 0;

  factory MeasurementCardData.fromType({
    required MeasurementCardsResponse cards,
    required MeasurementCardType type,
    required S s,
  }) {
    switch (type) {
      case MeasurementCardType.weight:
        return MeasurementCardData(
          title: s.weight,
          icon: Icons.monitor_weight,
          gradient: ColorsManager.weightCardGradient,
          firstValue: cards.weightCard.firstWeight,
          lastValue: cards.weightCard.lastWeight,
          goal: cards.weightCard.weightGoal,
          change: cards.weightCard.weightLost,
          unit: s.kg,
          isPositiveGood: false,
        );
      case MeasurementCardType.bodyFat:
        return MeasurementCardData(
          title: s.body_fat,
          icon: Icons.water_drop,
          gradient: ColorsManager.bodyFatCardGradient,
          firstValue: cards.bodyFatCard.firstBodyFat,
          lastValue: cards.bodyFatCard.lastBodyFat,
          goal: cards.bodyFatCard.bodyFatGoal,
          change: cards.bodyFatCard.bodyFatLost,
          unit: '%',
          isPositiveGood: false,
        );
      case MeasurementCardType.muscleMass:
        return MeasurementCardData(
          title: s.muscle_mass,
          icon: Icons.fitness_center,
          gradient: ColorsManager.muscleMassCardGradient,
          firstValue: cards.muscleMassCard.firstMuscleMass,
          lastValue: cards.muscleMassCard.lastMuscleMass,
          goal: cards.muscleMassCard.muscleMassGoal,
          change: cards.muscleMassCard.muscleMassGained,
          unit: s.kg,
          isPositiveGood: true,
        );
    }
  }
}
