import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../../core/common_ui/widgets/app_logger.dart';
import '../../../../../core/helpers/repository_helper.dart';
import '../../../../../core/networking/api_constants.dart';
import '../../../../../core/networking/dio_helper.dart';
import '../../../../../core/networking/error/failures.dart';
import '../../../data/models/login_profile_model.dart';
import '../../../data/models/params/complete_profile_params.dart';
import '../../../data/models/params/reset_password_request_params.dart';
import '../../../data/models/params/update_profile_params.dart';
import 'profile_repository.dart';

class ProfileRepositoryImpl extends RepositoryHelper
    implements ProfileRepository {
  final ApiService _apiService;

  ProfileRepositoryImpl(this._apiService);

  LoginProfileModel _parseProfile(Response response) {
    final data = response.data;
    if (data == null) {
      throw const FormatException('No profile data received');
    }
    return LoginProfileModel.fromJson(data as Map<String, dynamic>);
  }

  Never _throwBadResponse(Response response) {
    throw DioException(
      requestOptions: response.requestOptions,
      response: response,
      type: DioExceptionType.badResponse,
    );
  }

  @override
  Future<Either<Failure, LoginProfileModel>> completeProfile(
    CompleteProfileParams params,
  ) => execute(() async {
    final response = await _apiService.postRequestWithUrlEncoded(
      ApiEndpoints.completeProfile,
      params.toMap(),
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return _parseProfile(response);
    }
    _throwBadResponse(response);
  });

  @override
  Future<Either<Failure, LoginProfileModel>> getProfile() => execute(() async {
    final response = await _apiService.get(ApiEndpoints.getProfile);
    if (response.statusCode == 200) {
      return _parseProfile(response);
    }
    _throwBadResponse(response);
  });

  @override
  Future<Either<Failure, LoginProfileModel>> updateProfile(
    UpdateProfileParams params,
  ) => execute(() async {
    final response = await _apiService.patchRequestWithFormData(
      ApiEndpoints.updateProfile,
      params.toFormData(),
    );
    if (response.statusCode == 200) {
      return _parseProfile(response);
    }
    _throwBadResponse(response);
  });

  @override
  Future<Either<Failure, void>> changePassword(ChangePasswordRequest request) =>
      execute(() async {
        final response = await _apiService.postRequest(
          ApiEndpoints.changePassword,
          data: request.toJson(),
        );
        if (response.statusCode == 200 || response.statusCode == 204) return;
        _throwBadResponse(response);
      });

  @override
  Future<Either<Failure, void>> deleteAccount() => execute(() async {
    final response = await _apiService.deleteRequest(
      ApiEndpoints.deleteAccount,
    );
    if (response.statusCode == 200 || response.statusCode == 204) return;
    AppLogger.w('Account deletion failed with status ${response.statusCode}');
    _throwBadResponse(response);
  });
}
