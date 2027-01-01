import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/helpers/repository_helper.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/dio_helper.dart';
import '../../../../core/networking/error/failures.dart';
import '../../domain/repository/trainer_requests_repository.dart';
import '../models/trainee_request_model.dart';

class TrainerRequestsRepositoryImpl extends RepositoryHelper
    implements TrainerRequestsRepository {
  final ApiService _apiService;

  TrainerRequestsRepositoryImpl(this._apiService);

  Future<void> _postIgnoringBackendFilenameIoBug(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    dynamic data,
  }) async {
    try {
      final res = await _apiService.postRequest(
        endpoint,
        queryParameters: queryParameters,
        data: data,
      );
      if (res.statusCode == 200 ||
          res.statusCode == 201 ||
          res.statusCode == 204) {
        return;
      }
      throw DioException(requestOptions: res.requestOptions, response: res);
    } on DioException catch (e) {
      if (e.response?.statusCode == 500) {
        final errorData = e.response?.data;
        if (errorData is Map) {
          final ioError = errorData['errors']?['IO']?.toString() ?? '';
          // Backend returns a spurious IO filename error after committing the request.
          if (ioError.contains('filename')) return;
        }
      }
      rethrow;
    }
  }

  @override
  Future<Either<Failure, List<TraineeRequest>>> getSentRequests({
    int pageSize = 10,
    int pageNumber = 1,
  }) => execute(() async {
    final response = await _apiService.get(
      ApiEndpoints.receivedTrainerRequests,
      queryParameters: {'pageSize': pageSize, 'pageNumber': pageNumber},
    );
    if (response.data == null || response.data == '') return [];
    if (response.data is! Map<String, dynamic>) {
      throw const FormatException('Invalid response format');
    }
    final responseData = response.data as Map<String, dynamic>;
    final requestsList = responseData['requests'];
    if (requestsList is! List) {
      throw const FormatException('Invalid "requests" format');
    }
    return requestsList
        .map((json) => TraineeRequest.fromJson(json as Map<String, dynamic>))
        .where((request) => request.isPending)
        .toList();
  });

  @override
  Future<Either<Failure, List<Trainee>>> getAllTrainees({
    String searchTerm = '',
    int pageSize = 20,
    int pageNumber = 1,
  }) => execute(() async {
    final response = await _apiService.get(
      ApiEndpoints.allUsers,
      queryParameters: {
        'searchTerm': searchTerm,
        'pageSize': pageSize,
        'pageNumber': pageNumber,
      },
    );
    if (response.data == null) return [];
    if (response.data is! List) {
      throw const FormatException('Invalid response format');
    }
    return (response.data as List)
        .map((json) => Trainee.fromJson(json as Map<String, dynamic>))
        .toList();
  });

  @override
  Future<Either<Failure, void>> acceptRequest(String requestId) => execute(
    () => _postIgnoringBackendFilenameIoBug(
      ApiEndpoints.acceptTrainerRequest(requestId),
    ),
  );

  @override
  Future<Either<Failure, void>> rejectRequest(String requestId) => execute(
    () => _postIgnoringBackendFilenameIoBug(
      ApiEndpoints.rejectTrainerRequest(requestId),
    ),
  );

  @override
  Future<Either<Failure, void>> sendRequest(
    String traineeId, {
    String? message,
  }) => execute(
    () => _postIgnoringBackendFilenameIoBug(
      ApiEndpoints.sendTrainerRequest,
      queryParameters: {'traineeId': traineeId},
      // Backend expects the message key even when null.
      data: {'message': message},
    ),
  );
}
