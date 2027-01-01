import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:fitrix/core/common_ui/widgets/app_logger.dart';
import 'package:fitrix/core/helpers/repository_helper.dart';
import 'package:fitrix/core/networking/api_constants.dart';
import 'package:fitrix/core/networking/dio_helper.dart';
import 'package:fitrix/core/networking/error/failures.dart';
import 'package:fitrix/core/networking/token_manager.dart';
import '../models/login_response_model.dart';
import '../models/params/login_params.dart';
import '../models/params/register_params.dart';
import '../models/user_model.dart';
import '../../domain/repositories/auth_repositories/auth_repository.dart';

class AuthRepositoryImpl extends RepositoryHelper implements AuthRepository {
  final ApiService _apiService;
  final TokenManager _tokenManager;

  AuthRepositoryImpl(this._apiService, {TokenManager? tokenManager})
    : _tokenManager = tokenManager ?? TokenManager.instance;

  @override
  Future<Either<Failure, UserModel>> register(RegisterParams params) {
    return execute(() async {
      final response = await _apiService.postRequest(
        ApiEndpoints.register,
        data: params.toJson(),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        final userData = data['data'] ?? data['user'] ?? data;
        return UserModel.fromJson(userData as Map<String, dynamic>);
      }
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        type: DioExceptionType.badResponse,
      );
    });
  }

  @override
  Future<Either<Failure, LoginResponseModel>> login(LoginParams params) async {
    try {
      final response = await _apiService.postRequest(
        ApiEndpoints.login,
        data: params.toJson(),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final loginResponse = LoginResponseModel.fromJson(
          response.data as Map<String, dynamic>,
        );
        await _tokenManager.saveTokens(
          accessToken: loginResponse.token.accessToken,
          refreshToken: loginResponse.token.refreshToken,
          expiresOnUtc: loginResponse.token.expiresOnUtc,
        );
        return Right(loginResponse);
      }
      if (response.statusCode == 404 || response.statusCode == 401) {
        return Left(
          ServerFailure('Invalid email or password. Please try again.'),
        );
      }
      return Left(
        ServerFailure.fromResponse(response.statusCode, response.data),
      );
    } on DioException catch (e) {
      if (e.response?.statusCode == 404 || e.response?.statusCode == 401) {
        return Left(
          ServerFailure('Invalid email or password. Please try again.'),
        );
      }
      return Left(ServerFailure.fromDioException(e));
    } catch (e, stack) {
      AppLogger.e('Login unexpected error', error: e, stackTrace: stack);
      return Left(ServerFailure('Unexpected error occurred.'));
    }
  }

  @override
  Future<Either<Failure, void>> forgotPassword(String email) {
    return execute(() async {
      final response = await _apiService.postRequest(
        ApiEndpoints.forgotPassword,
        data: {'email': email},
      );
      if (response.statusCode == 200) return;
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        type: DioExceptionType.badResponse,
      );
    });
  }

  @override
  Future<Either<Failure, void>> refreshSession() async {
    final refreshToken = await _tokenManager.getRefreshToken();
    final expiredAccessToken = await _tokenManager.getAccessToken();
    if (refreshToken == null ||
        refreshToken.isEmpty ||
        expiredAccessToken == null ||
        expiredAccessToken.isEmpty) {
      return Left(ServerFailure('Missing session credentials.'));
    }

    return execute(() async {
      final response = await _apiService.postRequest(
        ApiEndpoints.refreshToken,
        data: {
          'refreshToken': refreshToken,
          'expiredAccessToken': expiredAccessToken,
        },
      );
      if (response.statusCode != 200 ||
          response.data is! Map<String, dynamic>) {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
        );
      }
      final data = response.data as Map<String, dynamic>;
      final newAccessToken = data['accessToken'] ?? data['access_token'];
      if (newAccessToken is! String || newAccessToken.isEmpty) {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
        );
      }
      final newRefreshToken = data['refreshToken'] ?? data['refresh_token'];
      final expiresRaw = data['expiresOnUtc'];
      final fallbackExpiry = DateTime.now().toUtc().add(
        const Duration(hours: 1),
      );
      final expiresOnUtc = expiresRaw is String
          ? (DateTime.tryParse(expiresRaw) ?? fallbackExpiry)
          : fallbackExpiry;

      await _tokenManager.saveTokens(
        accessToken: newAccessToken,
        refreshToken: newRefreshToken is String
            ? newRefreshToken
            : refreshToken,
        expiresOnUtc: expiresOnUtc,
      );
    });
  }
}
