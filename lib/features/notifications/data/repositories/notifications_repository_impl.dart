import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/helpers/repository_helper.dart';
import '../../../../core/networking/dio_helper.dart';
import '../../../../core/networking/error/failures.dart';
import '../models/notification_model.dart';
import '../../domain/repository.dart';

class NotificationsRepositoryImpl extends RepositoryHelper
    implements NotificationsRepository {
  final ApiService apiService;

  NotificationsRepositoryImpl({required this.apiService});

  Never _throwBadResponse(Response response) {
    throw DioException(
      requestOptions: response.requestOptions,
      response: response,
      type: DioExceptionType.badResponse,
    );
  }

  @override
  Future<Either<Failure, List<NotificationModel>>> getNotifications({
    int pageSize = 20,
    int pageNumber = 1,
    bool unreadOnly = false,
  }) => execute(() async {
    final response = await apiService.get(
      '/Notification/my-notifications',
      queryParameters: {
        'pageSize': pageSize,
        'pageNumber': pageNumber,
        'unreadOnly': unreadOnly,
      },
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return (response.data as List<dynamic>)
          .map(
            (json) => NotificationModel.fromJson(json as Map<String, dynamic>),
          )
          .toList();
    }
    _throwBadResponse(response);
  });

  @override
  Future<Either<Failure, int>> getUnreadCount() => execute(() async {
    final response = await apiService.get('/Notification/unread-count');
    if (response.statusCode == 200 || response.statusCode == 201) {
      return response.data as int;
    }
    _throwBadResponse(response);
  });

  @override
  Future<Either<Failure, void>> markAsRead(String notificationId) =>
      execute(() async {
        final response = await apiService.putRequest(
          '/Notification/$notificationId/mark-read',
        );
        if (response.statusCode == 200 || response.statusCode == 201) return;
        _throwBadResponse(response);
      });

  @override
  Future<Either<Failure, void>> markAllAsRead() => execute(() async {
    final response = await apiService.putRequest('/Notification/mark-all-read');
    if (response.statusCode == 200 || response.statusCode == 201) return;
    _throwBadResponse(response);
  });

  @override
  Future<Either<Failure, void>> deleteNotification(String notificationId) =>
      execute(() async {
        final response = await apiService.deleteRequest(
          '/Notification/$notificationId',
        );
        if (response.statusCode == 200 || response.statusCode == 201) return;
        _throwBadResponse(response);
      });
}
