import '../../../../core/common_ui/widgets/app_logger.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../../core/helpers/celebration_prefs.dart';
import '../../data/models/measurement_chart_models.dart';
import '../../data/models/progress_models.dart';
import '../../domain/progress_repository.dart';
import 'progress_state.dart';

class ProgressCubit extends Cubit<ProgressState> {
  final ProgressRepository _repository;

  ProgressCubit({required ProgressRepository repository})
    : _repository = repository,
      super(ProgressInitial());

  Future<void> loadProgress() async {
    emit(ProgressLoading());

    final cardsResult = await _repository.getMeasurementCards();

    await cardsResult.fold(
      (failure) async {
        AppLogger.w(
          'Failed to load measurement cards: ${failure.errorMessage}',
        );
        emit(ProgressError(failure.errorMessage));
      },
      (cards) async {
        final statsResult = await _repository.getStatistics();

        statsResult.fold(
          (failure) {
            AppLogger.d('⚠️ Statistics failed: ${failure.errorMessage}');
            emit(
              ProgressLoaded(
                measurementCards: cards,
                selectedCardType: MeasurementCardType.weight,
                statistics: null,
              ),
            );
          },
          (stats) {
            emit(
              ProgressLoaded(
                measurementCards: cards,
                selectedCardType: MeasurementCardType.weight,
                statistics: stats,
              ),
            );

            _checkAndCelebrate(cards);
          },
        );
      },
    );
  }

  Future<void> refreshData() async {
    if (state is! ProgressLoaded) return;

    final cardsResult = await _repository.getMeasurementCards();

    await cardsResult.fold(
      (failure) {
        AppLogger.d('⚠️ Refresh failed: ${failure.errorMessage}');
        // Keep existing data visible on refresh failure instead of emitting an error state.
      },
      (cards) async {
        final statsResult = await _repository.getStatistics();

        statsResult.fold(
          (failure) {
            AppLogger.d(
              '⚠️ Statistics refresh failed: ${failure.errorMessage}',
            );
            emit(
              (state as ProgressLoaded).copyWith(
                measurementCards: cards,
                statistics: null,
              ),
            );
          },
          (stats) {
            emit(
              (state as ProgressLoaded).copyWith(
                measurementCards: cards,
                statistics: stats,
              ),
            );

            _checkAndCelebrate(cards);
          },
        );
      },
    );
  }

  void switchCardType(MeasurementCardType type) {
    if (state is ProgressLoaded) {
      emit((state as ProgressLoaded).copyWith(selectedCardType: type));
    }
  }

  void dismissCelebration() {
    if (state is ProgressLoaded) {
      emit((state as ProgressLoaded).copyWith(shouldShowCelebration: false));
    }
  }

  Future<void> loadMeasurementCharts({int days = 30}) async {
    emit(ChartLoading());

    final result = await _repository.getMeasurementCharts(days: days);

    result.fold(
      (failure) {
        AppLogger.w(
          'Failed to load measurement charts: ${failure.errorMessage}',
        );
        emit(ChartError(failure.errorMessage));
      },
      (charts) {
        emit(
          ChartLoaded(
            charts: charts,
            selectedPeriod: TimePeriod.values.firstWhere(
              (p) => p.days == days,
              orElse: () => TimePeriod.month,
            ),
          ),
        );
      },
    );
  }

  void changeTimePeriod(TimePeriod period) {
    loadMeasurementCharts(days: period.days);
  }

  void changeMetric(MeasurementCardType metric) {
    if (state is ChartLoaded) {
      emit((state as ChartLoaded).copyWith(selectedMetric: metric));
    }
  }

  void changeChartType(ChartType chartType) {
    if (state is ChartLoaded) {
      emit((state as ChartLoaded).copyWith(selectedChartType: chartType));
    }
  }

  String? _currentExerciseId;

  Future<void> loadExerciseProgress(
    String exerciseId, {
    TimePeriod period = TimePeriod.month,
  }) async {
    _currentExerciseId = exerciseId;
    emit(ExerciseProgressLoading());

    final result = await _repository.getExerciseProgress(
      exerciseId,
      days: period.days,
    );

    result.fold(
      (failure) {
        AppLogger.w(
          'Failed to load exercise progress: ${failure.errorMessage}',
        );
        emit(ExerciseProgressError(failure.errorMessage));
      },
      (response) {
        emit(
          ExerciseProgressLoaded(
            charts: response,
            selectedMetric: ExerciseMetricType.weight,
            selectedPeriod: period,
          ),
        );
      },
    );
  }

  void changeExerciseMetric(ExerciseMetricType metric) {
    if (state is ExerciseProgressLoaded) {
      final currentState = state as ExerciseProgressLoaded;
      emit(currentState.copyWith(selectedMetric: metric));
    }
  }

  void changeExerciseTimePeriod(TimePeriod period) {
    if (state is ExerciseProgressLoaded && _currentExerciseId != null) {
      loadExerciseProgress(_currentExerciseId!, period: period);
    }
  }

  void changeExerciseChartType(ChartType chartType) {
    if (state is ExerciseProgressLoaded) {
      final currentState = state as ExerciseProgressLoaded;
      emit(currentState.copyWith(selectedChartType: chartType));
    }
  }

  void _checkAndCelebrate(MeasurementCardsResponse cards) async {
    final isCelebrationDisabled =
        await CelebrationPrefs.isCelebrationDisabled();
    if (isCelebrationDisabled) {
      AppLogger.d('🔕 Celebrations disabled by user');
      return;
    }

    final weightCard = cards.weightCard;
    final weightChange = (weightCard.firstWeight - weightCard.lastWeight).abs();

    AppLogger.d('🏋️ Weight Change: ${weightChange.toStringAsFixed(1)}kg');

    if (weightChange >= 0.5) {
      if (weightCard.weightGoal != null) {
        final goal = weightCard.weightGoal!;
        final startToGoal = (weightCard.firstWeight - goal).abs();
        final currentToGoal = (weightCard.lastWeight - goal).abs();
        final progressPercent =
            ((startToGoal - currentToGoal) / startToGoal * 100).clamp(0, 100);

        final isGoodDirection = progressPercent > 0;

        final message = _getLocalizedCelebrationMessage(
          weightChange: weightChange,
          isGoodDirection: isGoodDirection,
        );

        Future.delayed(const Duration(milliseconds: 800), () {
          if (state is ProgressLoaded) {
            emit(
              (state as ProgressLoaded).copyWith(
                shouldShowCelebration: true,
                celebrationMessage: message,
                celebrationProgress: progressPercent.clamp(1, 100).toDouble(),
              ),
            );
          }
        });
      }
    }
  }

  String _getLocalizedCelebrationMessage({
    required double weightChange,
    required bool isGoodDirection,
  }) {
    final locale = Intl.getCurrentLocale();
    final isArabic = locale.startsWith('ar');

    if (isGoodDirection) {
      if (isArabic) {
        return '🎯 تحديث الوزن!\nتغير وزنك ${weightChange.toStringAsFixed(1)} كجم!';
      } else {
        return '🎯 Weight Update!\nYou changed ${weightChange.toStringAsFixed(1)}kg!';
      }
    } else {
      if (isArabic) {
        return '📊 تم تسجيل الوزن!\nتم تسجيل تغيير ${weightChange.toStringAsFixed(1)} كجم!';
      } else {
        return '📊 Weight Tracked!\n${weightChange.toStringAsFixed(1)}kg change recorded!';
      }
    }
  }
}
