import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:fitrix/core/helpers/repository_helper.dart';
import 'package:fitrix/core/networking/api_constants.dart';
import 'package:fitrix/core/networking/dio_helper.dart';
import 'package:fitrix/core/networking/error/failures.dart';
import '../achievements_models.dart';
import '../../domain/achievements_repository.dart';

class AchievementsRepositoryImpl extends RepositoryHelper
    implements AchievementsRepository {
  final ApiService _dioClient;

  AchievementsRepositoryImpl(this._dioClient);

  @override
  Future<Either<Failure, AchievementsResponse>> getAchievements() =>
      execute(() async {
        final response = await _dioClient.get(ApiEndpoints.recordsAchievements);
        if (response.statusCode == 200) {
          return AchievementsResponse.fromJson(response.data);
        }
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
        );
      });
}
