import '../../../../core/common_ui/widgets/app_logger.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../../core/helpers/celebration_prefs.dart';
import '../../../../core/helpers/cubit_safety_mixin.dart';
import '../../../../core/networking/error/failures.dart';
import '../../data/models/measurement_chart_models.dart';
import '../../data/models/progress_models.dart';
import '../../domain/progress_repository.dart';
import 'progress_state.dart';

class ProgressCubit extends Cubit<ProgressState>
    with SafeEmitMixin<ProgressState> {
  final ProgressRepository _repository;

  ProgressCubit({required ProgressRepository repository})
    : _repository = repository,
      super(ProgressInitial());

  Future<void> loadProgress() async {
    final requestId = nextRequestId();
    safeEmit(ProgressLoading());

    final cardsResult = await _repository.getMeasurementCards();
    if (!isCurrentRequest(requestId)) return;

    await cardsResult.fold(
      (failure) async {
        if (failure is CancelledFailure) return;
        AppLogger.w(
          'Failed to load measurement cards: ${failure.errorMessage}',
        );
        safeEmit(ProgressError(failure.errorMessage));
      },
      (cards) async {
        final statsResult = await _repository.getStatistics();
        if (!isCurrentRequest(requestId)) return;

        statsResult.fold(
          (failure) {
            if (failure is CancelledFailure) return;
            AppLogger.d('Statistics failed');
            safeEmit(
              ProgressLoaded(
                measurementCards: cards,
                selectedCardType: MeasurementCardType.weight,
                statistics: null,
              ),
            );
          },
          (stats) {
            safeEmit(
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
    final requestId = nextRequestId();

    final cardsResult = await _repository.getMeasurementCards();
    if (!isCurrentRequest(requestId)) return;

    await cardsResult.fold(
      (failure) async {
        if (failure is CancelledFailure) return;
        AppLogger.d('Refresh failed');
      },
      (cards) async {
        final statsResult = await _repository.getStatistics();
        if (!isCurrentRequest(requestId) || state is! ProgressLoaded) return;

        statsResult.fold(
          (failure) {
            if (failure is CancelledFailure) return;
            AppLogger.d('Statistics refresh failed');
            safeEmit(
              (state as ProgressLoaded).copyWith(
                measurementCards: cards,
                statistics: null,
              ),
            );
          },
          (stats) {
            safeEmit(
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
    final requestId = nextRequestId();
    safeEmit(ChartLoading());

    final result = await _repository.getMeasurementCharts(days: days);
    if (!isCurrentRequest(requestId)) return;

    result.fold(
      (failure) {
        if (failure is CancelledFailure) return;
        AppLogger.w(
          'Failed to load measurement charts: ${failure.errorMessage}',
        );
        safeEmit(ChartError(failure.errorMessage));
      },
      (charts) {
        safeEmit(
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
    final requestId = nextRequestId();
    _currentExerciseId = exerciseId;
    safeEmit(ExerciseProgressLoading());

    final result = await _repository.getExerciseProgress(
      exerciseId,
      days: period.days,
    );
    if (!isCurrentRequest(requestId)) return;

    result.fold(
      (failure) {
        if (failure is CancelledFailure) return;
        AppLogger.w(
          'Failed to load exercise progress: ${failure.errorMessage}',
        );
        safeEmit(ExerciseProgressError(failure.errorMessage));
      },
      (response) {
        safeEmit(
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
          if (!isClosed && state is ProgressLoaded) {
            safeEmit(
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
