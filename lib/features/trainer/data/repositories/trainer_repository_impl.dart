import 'package:dartz/dartz.dart';
import '../../../../core/helpers/repository_helper.dart';
import '../../../../core/networking/dio_helper.dart';
import '../../../../core/networking/error/failures.dart';
import '../../domain/repositories/trainer_repository.dart';
import '../models/trainee_data.dart';
import '../models/trainee_progress_data.dart';
import '../models/trainer_dashboard_data.dart';
import '../models/trainer_request.dart';
import '../models/user_dto.dart';
import '../models/workout_session_res.dart';

class TrainerRepositoryImpl extends RepositoryHelper
    implements TrainerRepository {
  final ApiService _apiService;

  TrainerRepositoryImpl(this._apiService);

  @override
  Future<Either<Failure, List<TraineeData>>> getTrainees() => execute(() async {
    final response = await _apiService.get('/Trainer/trainees');
    return (response.data as List).map((e) => TraineeData.fromJson(e)).toList();
  });

  @override
  Future<Either<Failure, TraineeData>> getTrainee(String traineeId) =>
      execute(() async {
        final response = await _apiService.get('/Trainer/trainees');
        if (response.data is! List) {
          throw const FormatException('Invalid response format');
        }
        final traineesList = response.data as List;
        final traineeJson = traineesList.firstWhere(
          (item) => item['traineeId'] == traineeId,
          orElse: () => null,
        );
        if (traineeJson == null) {
          throw StateError('Trainee not found with ID: $traineeId');
        }
        return TraineeData.fromJson(traineeJson as Map<String, dynamic>);
      });

  @override
  Future<Either<Failure, Unit>> removeTrainee(String traineeId) =>
      execute(() async {
        await _apiService.deleteRequest('/Trainer/trainees/$traineeId');
        return unit;
      });

  @override
  Future<Either<Failure, TrainerDashboardData>> getDashboard() =>
      execute(() async {
        final response = await _apiService.get('/Trainer/dashboard');
        return TrainerDashboardData.fromJson(response.data);
      });

  @override
  Future<Either<Failure, WorkoutSessionRes>> createSessionForTrainee({
    required String traineeId,
    required DateTime date,
    String? notes,
  }) => execute(() async {
    final response = await _apiService.postRequest(
      '/Trainer/trainees/$traineeId/sessions',
      queryParameters: {
        'date': date.toIso8601String(),
        if (notes != null) 'notes': notes,
      },
    );
    return WorkoutSessionRes.fromJson(response.data);
  });

  @override
  Future<Either<Failure, List<WorkoutSessionRes>>> getTraineeSessions({
    required String traineeId,
    int pageSize = 10,
    int pageNumber = 1,
  }) => execute(() async {
    final response = await _apiService.get(
      '/Trainer/trainees/$traineeId/sessions',
      queryParameters: {'pageSize': pageSize, 'pageNumber': pageNumber},
    );
    return (response.data as List)
        .map((e) => WorkoutSessionRes.fromJson(e))
        .toList();
  });

  @override
  Future<Either<Failure, TraineeProgressData>> getTraineeProgress({
    required String traineeId,
    int days = 30,
    String? sectionId,
  }) => execute(() async {
    final response = await _apiService.get(
      '/Trainer/trainees/$traineeId/progress',
      queryParameters: {
        'days': days,
        if (sectionId != null) 'sectionId': sectionId,
      },
    );
    return TraineeProgressData.fromJson(response.data);
  });

  @override
  Future<Either<Failure, List<TrainerRequestResponse>>> getReceivedRequests({
    int pageSize = 10,
    int pageNumber = 1,
  }) => execute(() async {
    final response = await _apiService.get(
      '/TrainerRequest/received',
      queryParameters: {'pageSize': pageSize, 'pageNumber': pageNumber},
    );
    return (response.data['requests'] as List)
        .map((e) => TrainerRequestResponse.fromJson(e))
        .toList();
  });

  @override
  Future<Either<Failure, TrainerRequestResponse>> acceptRequest(
    String requestId,
  ) => execute(() async {
    final response = await _apiService.postRequest(
      '/TrainerRequest/accept/$requestId',
    );
    return TrainerRequestResponse.fromJson(response.data);
  });

  @override
  Future<Either<Failure, TrainerRequestResponse>> rejectRequest(
    String requestId,
  ) => execute(() async {
    final response = await _apiService.postRequest(
      '/TrainerRequest/reject/$requestId',
    );
    return TrainerRequestResponse.fromJson(response.data);
  });

  @override
  Future<Either<Failure, TrainerRequestResponse>> sendRequest({
    required String userId,
    String? message,
  }) => execute(() async {
    final response = await _apiService.postRequest(
      '/TrainerRequest/send',
      data: {'traineeId': userId, if (message != null) 'message': message},
    );
    return TrainerRequestResponse.fromJson(response.data);
  });

  @override
  Future<Either<Failure, Unit>> cancelRequest(String requestId) =>
      execute(() async {
        await _apiService.deleteRequest('/TrainerRequest/cancel/$requestId');
        return unit;
      });

  @override
  Future<Either<Failure, List<UserDto>>> getAllUsers({
    String? searchTerm,
    int pageSize = 10,
    int pageNumber = 1,
  }) => execute(() async {
    final response = await _apiService.get(
      '/TrainerRequest/all-users',
      queryParameters: {
        if (searchTerm != null) 'searchTerm': searchTerm,
        'pageSize': pageSize,
        'pageNumber': pageNumber,
      },
    );
    return (response.data as List).map((e) => UserDto.fromJson(e)).toList();
  });
}
