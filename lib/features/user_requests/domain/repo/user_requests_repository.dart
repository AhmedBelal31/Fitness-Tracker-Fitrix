import 'package:dartz/dartz.dart';
import '../../../../core/networking/error/failures.dart';
import '../../data/trainer.dart';
import '../../data/user_request.dart';

abstract class UserRequestsRepository {
  Future<Either<Failure, void>> sendRequest(
    String trainerId, {
    String? message,
  });

  Future<Either<Failure, List<UserRequest>>> getSentRequests({
    int pageSize = 10,
    int pageNumber = 1,
  });

  Future<Either<Failure, List<UserRequest>>> getReceivedRequests({
    int pageSize = 10,
    int pageNumber = 1,
  });

  Future<Either<Failure, void>> cancelRequest(String requestId);

  Future<Either<Failure, void>> acceptRequest(String requestId);

  Future<Either<Failure, void>> rejectRequest(String requestId);

  Future<Either<Failure, List<Trainer>>> getAllTrainers({
    String searchTerm = '',
    int pageSize = 10,
    int pageNumber = 1,
  });

  Future<Either<Failure, UserRequest>> getRequestById(String requestId);
}
