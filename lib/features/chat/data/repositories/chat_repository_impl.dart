import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/helpers/repository_helper.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/dio_helper.dart';
import '../../../../core/networking/error/failures.dart';
import '../../domain/repositories/chat_repository.dart';
import '../models/chat_conversation.dart';
import '../models/chat_message.dart';

class ChatRepositoryImpl extends RepositoryHelper implements ChatRepository {
  final ApiService apiService;

  ChatRepositoryImpl({required this.apiService});

  @override
  Future<Either<Failure, List<ChatConversation>>> getConversations({
    int pageSize = 20,
    int pageNumber = 1,
  }) => execute(() async {
    final response = await apiService.get(
      ApiEndpoints.chatConversations,
      queryParameters: {'pageSize': pageSize, 'pageNumber': pageNumber},
    );
    return (response.data as List)
        .map((json) => ChatConversation.fromJson(json))
        .toList();
  });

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
    } catch (_) {
      return Left(ServerFailure('Failed to get/create conversation.'));
    }
  }

  @override
  Future<Either<Failure, ChatMessage>> sendMessage({
    required String conversationId,
    required String content,
  }) => execute(() async {
    final formData = FormData.fromMap({'Content': content, 'Type': 'Text'});
    final response = await apiService.postRequest(
      '${ApiEndpoints.chatConversations}/$conversationId/messages',
      data: formData,
    );
    return ChatMessage.fromJson(response.data);
  });

  @override
  Future<Either<Failure, List<ChatMessage>>> getMessages({
    required String conversationId,
    int pageSize = 50,
    int pageNumber = 1,
  }) => execute(() async {
    final response = await apiService.get(
      '${ApiEndpoints.chatConversations}/$conversationId/messages',
      queryParameters: {'pageSize': pageSize, 'pageNumber': pageNumber},
    );
    if (response.data is! List) return const <ChatMessage>[];
    return (response.data as List)
        .map((json) => ChatMessage.fromJson(json))
        .toList();
  });

  @override
  Future<Either<Failure, int>> getUnreadCount({String? conversationId}) =>
      execute(() async {
        final response = await apiService.get(
          ApiEndpoints.chatUnreadCount,
          queryParameters: conversationId != null
              ? {'conversationId': conversationId}
              : null,
        );
        return response.data as int;
      });
}
