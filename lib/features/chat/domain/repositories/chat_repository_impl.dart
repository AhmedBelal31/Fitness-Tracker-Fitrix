import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/common_ui/widgets/app_logger.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/dio_helper.dart';
import '../../../../core/networking/error/failures.dart';
import '../../data/models/chat_conversation.dart';
import '../../data/models/chat_message.dart';
import '../../domain/repositories/chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ApiService apiService;

  ChatRepositoryImpl({required this.apiService});

  @override
  Future<Either<Failure, List<ChatConversation>>> getConversations({
    int pageSize = 20,
    int pageNumber = 1,
  }) async {
    try {
      final response = await apiService.get(
        ApiEndpoints.chatConversations,
        queryParameters: {'pageSize': pageSize, 'pageNumber': pageNumber},
      );
      final conversations = (response.data as List)
          .map((json) => ChatConversation.fromJson(json))
          .toList();
      return Right(conversations);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioException(e));
    } catch (e, stack) {
      AppLogger.e('Failed to load conversations', error: e, stackTrace: stack);
      return Left(ServerFailure('Failed to load conversations.'));
    }
  }

  @override
  Future<Either<Failure, ChatConversation>> getOrCreateConversation({
    required String otherUserId,
  }) async {
    try {
      final response = await apiService.get(
        '${ApiEndpoints.chatConversations}/$otherUserId',
      );
      return Right(ChatConversation.fromJson(response.data));
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        final errorData = e.response?.data;
        if (errorData is Map &&
            errorData['errors']?['Profile_NotFound'] != null) {
          return Left(
            ServerFailure(
              'This user has not completed their profile setup yet. Please ask them to complete their profile first.',
            ),
          );
        }
      }
      return Left(ServerFailure.fromDioException(e));
    } catch (e, stack) {
      AppLogger.e(
        'Failed to get or create conversation',
        error: e,
        stackTrace: stack,
      );
      return Left(ServerFailure('Failed to get/create conversation.'));
    }
  }

  @override
  Future<Either<Failure, ChatMessage>> sendMessage({
    required String conversationId,
    required String content,
  }) async {
    try {
      final formData = FormData.fromMap({'Content': content, 'Type': 'Text'});
      final response = await apiService.postRequest(
        '${ApiEndpoints.chatConversations}/$conversationId/messages',
        data: formData,
      );
      return Right(ChatMessage.fromJson(response.data));
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioException(e));
    } catch (e, stack) {
      AppLogger.e('Failed to send message', error: e, stackTrace: stack);
      return Left(ServerFailure('Failed to send message.'));
    }
  }

  @override
  Future<Either<Failure, List<ChatMessage>>> getMessages({
    required String conversationId,
    int pageSize = 50,
    int pageNumber = 1,
  }) async {
    try {
      final response = await apiService.get(
        '${ApiEndpoints.chatConversations}/$conversationId/messages',
        queryParameters: {'pageSize': pageSize, 'pageNumber': pageNumber},
      );
      if (response.data is! List) return const Right(<ChatMessage>[]);
      final messages = (response.data as List)
          .map((json) => ChatMessage.fromJson(json))
          .toList();
      return Right(messages);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioException(e));
    } catch (e, stack) {
      AppLogger.e('Failed to load messages', error: e, stackTrace: stack);
      return Left(ServerFailure('Failed to load messages.'));
    }
  }

  @override
  Future<Either<Failure, int>> getUnreadCount({String? conversationId}) async {
    try {
      final response = await apiService.get(
        ApiEndpoints.chatUnreadCount,
        queryParameters: conversationId != null
            ? {'conversationId': conversationId}
            : null,
      );
      return Right(response.data as int);
    } on DioException catch (e) {
      return Left(ServerFailure.fromDioException(e));
    } catch (e, stack) {
      AppLogger.e('Failed to get unread count', error: e, stackTrace: stack);
      return Left(ServerFailure('Failed to get unread count.'));
    }
  }
}
