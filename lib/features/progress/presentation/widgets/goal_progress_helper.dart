class GoalProgressHelper {
  static double calculateProgress({
    required double startValue,
    required double currentValue,
    required double goalValue,
    required bool isPositiveGood,
  }) {
    if (isPositiveGood) {
      final totalDistance = goalValue - startValue;
      final progressMade = currentValue - startValue;

      if (totalDistance <= 0) return 0;

      final percentage = (progressMade / totalDistance) * 100;

      if (percentage < 0) return 0;

      return percentage.clamp(0, 100);
    } else {
      final totalDistance = startValue - goalValue;
      final progressMade = startValue - currentValue;

      if (totalDistance <= 0) return 0;

      final percentage = (progressMade / totalDistance) * 100;

      if (percentage < 0) return 0;

      return percentage.clamp(0, 100);
    }
  }

  static bool shouldCelebrate(double progressPercent, {double threshold = 10}) {
    return progressPercent >= threshold && progressPercent < 100;
  }

  static bool isGoalReached(double progressPercent) {
    return progressPercent >= 100;
  }

  static String getMilestoneMessage(double progressPercent) {
    if (progressPercent >= 100) {
      return '🎉 Goal Achieved! Amazing work!';
    } else if (progressPercent >= 75) {
      return '🔥 Almost there! Keep pushing!';
    } else if (progressPercent >= 50) {
      return '💪 Halfway there! You\'re doing great!';
    } else if (progressPercent >= 25) {
      return '⭐ Great progress! Keep it up!';
    } else if (progressPercent >= 10) {
      return '✨ Nice start! You\'re on the right track!';
    } else if (progressPercent >= 5) {
      return '🌟 Every step counts! Keep going!';
    }
    return '';
  }
}
