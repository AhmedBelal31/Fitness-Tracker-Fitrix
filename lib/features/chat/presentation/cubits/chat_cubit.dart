import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/cubit_safety_mixin.dart';
import '../../../../core/networking/error/failures.dart';
import '../../data/models/chat_conversation.dart';
import '../../data/models/chat_message.dart';
import '../../domain/repositories/chat_repository.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> with SafeEmitMixin<ChatState> {
  final ChatRepository repository;
  List<ChatMessage> _currentMessages = const [];
  ChatConversation? _currentConversation;
  bool _isSending = false;

  ChatCubit({required this.repository}) : super(const ChatInitial());

  Future<void> loadConversations({
    int pageSize = 20,
    int pageNumber = 1,
  }) async {
    final requestId = nextRequestId();
    safeEmit(const ChatLoading());

    final result = await repository.getConversations(
      pageSize: pageSize,
      pageNumber: pageNumber,
    );
    if (!isCurrentRequest(requestId)) return;

    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(ChatError(failure.errorMessage));
    }, (conversations) => safeEmit(ConversationsLoaded(conversations)));
  }

  Future<void> getOrCreateConversation({required String otherUserId}) async {
    final requestId = nextRequestId();
    safeEmit(const ChatLoading());

    final result = await repository.getOrCreateConversation(
      otherUserId: otherUserId,
    );
    if (!isCurrentRequest(requestId)) return;

    await result.fold(
      (failure) async {
        if (failure is CancelledFailure) return;
        safeEmit(ChatError(failure.errorMessage));
      },
      (conversation) async {
        _currentConversation = conversation;
        await loadMessages(conversationId: conversation.id);
      },
    );
  }

  Future<void> loadMessages({
    required String conversationId,
    int pageSize = 50,
    int pageNumber = 1,
  }) async {
    final requestId = nextRequestId();
    safeEmit(const ChatLoading());

    final result = await repository.getMessages(
      conversationId: conversationId,
      pageSize: pageSize,
      pageNumber: pageNumber,
    );
    if (!isCurrentRequest(requestId)) return;

    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(ChatError(failure.errorMessage));
    }, (messages) => _applyLoadedMessages(conversationId, messages));
  }

  void _applyLoadedMessages(String conversationId, List<ChatMessage> messages) {
    final conversation = ChatConversation(
      id: conversationId,
      otherUserId: '',
      otherUserName: '',
      unreadCount: 0,
      isOnline: false,
      createdAt: DateTime.now(),
    );
    _currentMessages = List<ChatMessage>.unmodifiable(messages);
    _currentConversation = conversation;
    safeEmit(MessagesLoaded(_currentMessages, conversation));
  }

  Future<void> sendMessage({
    required String conversationId,
    required String content,
  }) async {
    if (_isSending || content.trim().isEmpty) return;
    _isSending = true;

    try {
      final result = await repository.sendMessage(
        conversationId: conversationId,
        content: content,
      );
      if (isClosed) return;

      await result.fold(
        (failure) async {
          if (failure is CancelledFailure) return;
          safeEmit(ChatError(failure.errorMessage));
        },
        (message) async {
          _currentMessages = List<ChatMessage>.unmodifiable([
            message,
            ..._currentMessages,
          ]);
          if (_currentConversation == null ||
              _currentConversation!.id.isEmpty) {
            _currentConversation = ChatConversation(
              id: message.conversationId,
              otherUserId: conversationId,
              otherUserName: '',
              unreadCount: 0,
              isOnline: false,
              createdAt: DateTime.now(),
            );
          }
          safeEmit(MessageSent(message));
          await Future<void>.delayed(const Duration(milliseconds: 100));
          if (!isClosed && _currentConversation != null) {
            safeEmit(MessagesLoaded(_currentMessages, _currentConversation!));
          }
        },
      );
    } finally {
      _isSending = false;
    }
  }

  Future<void> getUnreadCount({String? conversationId}) async {
    final result = await repository.getUnreadCount(
      conversationId: conversationId,
    );
    if (isClosed) return;

    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(ChatError(failure.errorMessage));
    }, (count) => safeEmit(UnreadCountLoaded(count)));
  }

  void clearCurrentConversation() {
    _currentConversation = null;
    _currentMessages = const [];
  }
}
