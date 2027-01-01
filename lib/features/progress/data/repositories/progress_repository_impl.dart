import 'package:dartz/dartz.dart';
import 'package:fitrix/core/helpers/repository_helper.dart';
import 'package:fitrix/core/networking/api_constants.dart';
import 'package:fitrix/core/networking/dio_helper.dart';
import '../../../../core/networking/error/failures.dart';
import '../../../exercises/data/models/exercise_progress_response.dart';
import '../models/measurement_chart_models.dart';
import '../models/progress_models.dart';
import '../models/statistics_model.dart';
import '../../domain/progress_repository.dart';

class ProgressRepositoryImpl extends RepositoryHelper
    implements ProgressRepository {
  final ApiService apiService;

  ProgressRepositoryImpl({required this.apiService});

  @override
  Future<Either<Failure, MeasurementCardsResponse>> getMeasurementCards() =>
      execute(() async {
        final response = await apiService.get(ApiEndpoints.measurementCards);
        return MeasurementCardsResponse.fromJson(response.data);
      });

  @override
  Future<Either<Failure, MeasurementChartResponse>> getMeasurementCharts({
    int days = 30,
  }) => execute(() async {
    final response = await apiService.get(
      '${ApiEndpoints.measurementCharts}?days=$days',
    );
    return MeasurementChartResponse.fromJson(response.data);
  });

  @override
  Future<Either<Failure, StatisticsResponse>> getStatistics() =>
      execute(() async {
        final response = await apiService.get(ApiEndpoints.recordsStates);
        return StatisticsResponse.fromJson(response.data);
      });

  @override
  Future<Either<Failure, ExerciseProgressResponse>> getExerciseProgress(
    String exerciseId, {
    int days = 30,
  }) => execute(() async {
    final response = await apiService.get(
      '${ApiEndpoints.exerciseProgressCharts(exerciseId)}?days=$days',
    );
    return ExerciseProgressResponse.fromJson(response.data);
  });
}
