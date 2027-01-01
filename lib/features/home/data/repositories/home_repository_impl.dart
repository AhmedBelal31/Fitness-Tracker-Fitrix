import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/helpers/repository_helper.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/dio_helper.dart';
import '../../../../core/networking/error/failures.dart';
import '../dashboard_model.dart';
import '../trainee_model.dart';
import '../../domain/home_repository.dart';

class HomeRepositoryImpl extends RepositoryHelper implements HomeRepository {
  final ApiService _dioClient;

  HomeRepositoryImpl(this._dioClient);

  Never _throwBadResponse(Response response) {
    throw DioException(
      requestOptions: response.requestOptions,
      response: response,
      type: DioExceptionType.badResponse,
    );
  }

  @override
  Future<Either<Failure, DashboardModel>> getUserDashboard() =>
      execute(() async {
        final response = await _dioClient.get(ApiEndpoints.dashboard);
        if (response.statusCode == 200) {
          return DashboardModel.fromJson(response.data);
        }
        _throwBadResponse(response);
      });

  @override
  Future<Either<Failure, List<TraineeModel>>> getTrainees() =>
      execute(() async {
        final response = await _dioClient.get(ApiEndpoints.trainees);
        if (response.statusCode == 200) {
          return (response.data['trainees'] as List)
              .map((e) => TraineeModel.fromJson(e))
              .toList();
        }
        _throwBadResponse(response);
      });

  @override
  Future<Either<Failure, DashboardModel>> getTraineeDashboard(
    String traineeId,
  ) => execute(() async {
    final response = await _dioClient.get(
      ApiEndpoints.traineeDashboard(traineeId),
    );
    if (response.statusCode == 200) {
      return DashboardModel.fromJson(response.data);
    }
    _throwBadResponse(response);
  });
}
