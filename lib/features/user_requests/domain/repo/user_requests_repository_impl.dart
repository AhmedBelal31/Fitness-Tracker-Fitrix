import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:fitrix/features/user_requests/data/user_request.dart';
import '../../../../core/helpers/repository_helper.dart';
import '../../../../core/networking/dio_helper.dart';
import '../../../../core/networking/error/failures.dart';
import '../../../../core/networking/api_constants.dart';
import '../../data/trainer.dart';
import 'user_requests_repository.dart';

//
//
//   // ✅ Send a request to a trainer
//   // ✅ Send a request to a trainer
//   // ✅ Send a request to a trainer
//     String trainerId, {
//     String? message,
//   }) async {
//
//         ApiEndpoints.sendUserRequest,
//           'message': message, // ✅ Optional message from user
//
//           res.statusCode == 201 ||
//           res.statusCode == 204) {
//     } on DioException catch (e) {
//     } catch (e) {
//
//   // ✅ Get all sent requests (with pagination)
//   // ✅ Get all sent requests (sent by the user)
//     int pageSize = 10,
//     int pageNumber = 1,
//   }) async {
//
//         ApiEndpoints.sentUserRequests,
//
//         // ✅ Parse the wrapper object
//
//             .map((json) => UserRequest.fromJson(json))
//             .toList();
//
//           ServerFailure.fromResponse(response.statusCode, response.data),
//     } on DioException catch (e) {
//     } catch (e) {
//
//   // ✅ Get all received requests (with pagination)
//   // ✅ Get all received requests (from trainers)
//     int pageSize = 10,
//     int pageNumber = 1,
//   }) async {
//
//         ApiEndpoints.receivedUserRequests,
//
//
//             .map((json) => UserRequest.fromJson(json))
//             .where((request) => request.isPending) // ✅ Only pending
//             .toList();
//
//           ServerFailure.fromResponse(response.statusCode, response.data),
//     } on DioException catch (e) {
//     } catch (e) {
//
//   // ✅ Cancel a sent request
//
//         ApiEndpoints.cancelUserRequest(requestId),
//
//     } on DioException catch (e) {
//     } catch (e) {
//
//   // ✅ Accept a received request
//
//         ApiEndpoints.acceptUserRequest(requestId),
//
//     } on DioException catch (e) {
//     } catch (e) {
//
//   // ✅ Reject a received request
//
//         ApiEndpoints.rejectUserRequest(requestId),
//
//     } on DioException catch (e) {
//     } catch (e) {
//
//   // ✅ Get all trainers (with search and pagination)
//     String searchTerm = '',
//     int pageSize = 10,
//     int pageNumber = 1,
//   }) async {
//
//         ApiEndpoints.allTrainers,
//           'searchTerm': searchTerm,
//           'pageSize': pageSize,
//           'pageNumber': pageNumber,
//
//             .map((json) => Trainer.fromJson(json))
//             .toList();
//
//           ServerFailure.fromResponse(response.statusCode, response.data),
//     } on DioException catch (e) {
//     } catch (e) {
//
//   // ✅ Get request details by ID
//
//         ApiEndpoints.getUserRequestById(requestId),
//
//           ServerFailure.fromResponse(response.statusCode, response.data),
//     } on DioException catch (e) {
//     } catch (e) {

class UserRequestsRepositoryImpl extends RepositoryHelper
    implements UserRequestsRepository {
  final ApiService _apiService;

  UserRequestsRepositoryImpl(this._apiService);

  @override
  Future<Either<Failure, void>> sendRequest(
    String trainerId, {
    String? message,
  }) => execute(() async {
    final res = await _apiService.postRequest(
      ApiEndpoints.sendUserRequest,
      queryParameters: {'TrainerId': trainerId},
      data: {'message': message},
    );

    if (res.statusCode == 200 ||
        res.statusCode == 201 ||
        res.statusCode == 204) {
      return;
    }

    throw DioException(requestOptions: res.requestOptions, response: res);
  });

  // @override
  //   int pageSize = 10,
  //   int pageNumber = 1,
  // }) => execute(() async {
  //     ApiEndpoints.receivedUserRequests,
  //       .map((json) => UserRequest.fromJson(json))
  //       .where((request) => request.isPending)
  //       .toList();
  @override
  Future<Either<Failure, List<UserRequest>>> getReceivedRequests({
    int pageSize = 10,
    int pageNumber = 1,
  }) async {
    try {
      final response = await _apiService.get(
        ApiEndpoints.receivedUserRequests,
        queryParameters: {'pageSize': pageSize, 'pageNumber': pageNumber},
      );

      // Parse the nested response
      final responseData = UserRequestResponse.fromJson(response.data);

      // Only return pending requests (status = 1)
      final pendingRequests = responseData.requests
          .where((request) => request.status == 1)
          .toList();

      return Right(pendingRequests);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<UserRequest>>> getSentRequests({
    int pageSize = 10,
    int pageNumber = 1,
  }) => execute(() async {
    final response = await _apiService.get(
      ApiEndpoints.sentUserRequests,
      queryParameters: {'pageSize': pageSize, 'pageNumber': pageNumber},
    );
    final responseData = response.data as Map<String, dynamic>;
    final requestsList = responseData['requests'] as List;
    return requestsList.map((json) => UserRequest.fromJson(json)).toList();
  });

  @override
  Future<Either<Failure, void>> acceptRequest(String requestId) =>
      execute(() async {
        final res = await _apiService.postRequest(
          ApiEndpoints.acceptUserRequest(requestId),
        );
        if (res.statusCode == 200 || res.statusCode == 204) return;
        throw DioException(requestOptions: res.requestOptions, response: res);
      });

  @override
  Future<Either<Failure, void>> rejectRequest(String requestId) =>
      execute(() async {
        final res = await _apiService.postRequest(
          ApiEndpoints.rejectUserRequest(requestId),
        );
        if (res.statusCode == 200 || res.statusCode == 204) return;
        throw DioException(requestOptions: res.requestOptions, response: res);
      });

  @override
  Future<Either<Failure, void>> cancelRequest(String requestId) =>
      execute(() async {
        final res = await _apiService.deleteRequest(
          ApiEndpoints.cancelUserRequest(requestId),
        );
        if (res.statusCode == 200 || res.statusCode == 204) return;
        throw DioException(requestOptions: res.requestOptions, response: res);
      });

  @override
  Future<Either<Failure, List<Trainer>>> getAllTrainers({
    String searchTerm = '',
    int pageSize = 10,
    int pageNumber = 1,
  }) => execute(() async {
    final response = await _apiService.get(
      ApiEndpoints.allTrainers,
      queryParameters: {
        'searchTerm': searchTerm,
        'pageSize': pageSize,
        'pageNumber': pageNumber,
      },
    );
    return (response.data as List)
        .map((json) => Trainer.fromJson(json))
        .toList();
  });

  @override
  Future<Either<Failure, UserRequest>> getRequestById(String requestId) =>
      execute(() async {
        final response = await _apiService.get(
          ApiEndpoints.getUserRequestById(requestId),
        );
        return UserRequest.fromJson(response.data);
      });
}
