import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/common_ui/widgets/app_logger.dart';
import '../../../../core/helpers/cubit_safety_mixin.dart';
import '../../../../core/networking/error/failures.dart';
import '../../domain/repository.dart';
import 'notifications_state.dart';

class NotificationsCubit extends Cubit<NotificationsState>
    with SafeEmitMixin<NotificationsState> {
  final NotificationsRepository _repository;

  int _currentPage = 1;
  final int _pageSize = 20;

  NotificationsCubit({required NotificationsRepository repository})
    : _repository = repository,
      super(NotificationsInitial());

  Future<void> loadNotifications({bool refresh = false}) async {
    final requestId = nextRequestId();
    if (refresh) {
      _currentPage = 1;
      safeEmit(NotificationsLoading());
    }

    final notificationsResult = await _repository.getNotifications(
      pageNumber: _currentPage,
      pageSize: _pageSize,
    );
    if (!isCurrentRequest(requestId)) return;

    final unreadCountResult = await _repository.getUnreadCount();
    if (!isCurrentRequest(requestId)) return;

    notificationsResult.fold(
      (failure) {
        if (failure is CancelledFailure) return;
        safeEmit(NotificationsError(failure.errorMessage));
      },
      (notifications) {
        final unreadCount = unreadCountResult.fold((_) => 0, (count) => count);
        final current = state;
        if (current is NotificationsLoaded && !refresh) {
          safeEmit(
            NotificationsLoaded(
              notifications: [...current.notifications, ...notifications],
              unreadCount: unreadCount,
              hasMore: notifications.length == _pageSize,
            ),
          );
        } else {
          safeEmit(
            NotificationsLoaded(
              notifications: notifications,
              unreadCount: unreadCount,
              hasMore: notifications.length == _pageSize,
            ),
          );
        }
      },
    );
  }

  Future<void> fetchUnreadCount() async {
    final result = await _repository.getUnreadCount();
    if (isClosed) return;

    result.fold(
      (failure) {
        if (failure is CancelledFailure) return;
        AppLogger.d('Failed to get unread count');
      },
      (count) {
        final current = state;
        if (current is NotificationsLoaded) {
          safeEmit(current.copyWith(unreadCount: count));
        } else {
          safeEmit(
            NotificationsLoaded(
              notifications: const [],
              unreadCount: count,
              hasMore: true,
            ),
          );
        }
      },
    );
  }

  Future<void> loadMore() async {
    final current = state;
    if (current is! NotificationsLoaded || !current.hasMore) return;
    _currentPage++;
    await loadNotifications();
  }

  Future<void> refresh() => loadNotifications(refresh: true);

  Future<void> markAsRead(String notificationId) async {
    final currentState = state;
    if (currentState is! NotificationsLoaded) return;

    final updatedNotifications = currentState.notifications.map((notification) {
      if (notification.id == notificationId && !notification.isRead) {
        return notification.copyWith(isRead: true, readAtUtc: DateTime.now());
      }
      return notification;
    }).toList();

    final newUnreadCount = updatedNotifications.where((n) => !n.isRead).length;
    safeEmit(
      currentState.copyWith(
        notifications: updatedNotifications,
        unreadCount: newUnreadCount,
      ),
    );

    final result = await _repository.markAsRead(notificationId);
    if (isClosed) return;
    result.fold((failure) {
      if (failure is CancelledFailure) return;
      AppLogger.d('Failed to mark notification as read');
      safeEmit(currentState);
    }, (_) {});
  }

  Future<void> markAllAsRead() async {
    final currentState = state;
    if (currentState is! NotificationsLoaded) return;

    final updatedNotifications = currentState.notifications
        .map((n) => n.copyWith(isRead: true, readAtUtc: DateTime.now()))
        .toList();

    safeEmit(
      currentState.copyWith(
        notifications: updatedNotifications,
        unreadCount: 0,
      ),
    );

    final result = await _repository.markAllAsRead();
    if (isClosed) return;
    result.fold((failure) {
      if (failure is CancelledFailure) return;
      AppLogger.d('Failed to mark all notifications as read');
      safeEmit(currentState);
    }, (_) {});
  }

  Future<void> deleteNotification(String notificationId) async {
    final currentState = state;
    if (currentState is! NotificationsLoaded) return;

    final index = currentState.notifications.indexWhere(
      (n) => n.id == notificationId,
    );
    if (index == -1) return;

    final deletedNotification = currentState.notifications[index];
    final updatedNotifications = currentState.notifications
        .where((n) => n.id != notificationId)
        .toList();
    final newUnreadCount = deletedNotification.isRead
        ? currentState.unreadCount
        : (currentState.unreadCount - 1).clamp(0, 1 << 30);

    safeEmit(
      currentState.copyWith(
        notifications: updatedNotifications,
        unreadCount: newUnreadCount,
      ),
    );

    final result = await _repository.deleteNotification(notificationId);
    if (isClosed) return;
    result.fold((failure) {
      if (failure is CancelledFailure) return;
      AppLogger.d('Failed to delete notification');
      safeEmit(currentState);
    }, (_) {});
  }

  Future<void> updateUnreadCount() async {
    final result = await _repository.getUnreadCount();
    if (isClosed) return;
    result.fold((_) {}, (count) {
      final current = state;
      if (current is NotificationsLoaded) {
        safeEmit(current.copyWith(unreadCount: count));
      }
    });
  }
}
