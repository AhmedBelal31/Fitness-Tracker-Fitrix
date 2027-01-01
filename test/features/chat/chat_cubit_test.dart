import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:fitrix/core/networking/error/failures.dart';
import 'package:fitrix/features/chat/data/models/chat_conversation.dart';
import 'package:fitrix/features/chat/data/models/chat_message.dart';
import 'package:fitrix/features/chat/domain/repositories/chat_repository.dart';
import 'package:fitrix/features/chat/presentation/cubits/chat_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeChatRepository implements ChatRepository {
  final List<Completer<Either<Failure, List<ChatConversation>>>>
  conversationsQueue = [];
  Either<Failure, ChatMessage>? sendResult;
  int sendCalls = 0;

  @override
  Future<Either<Failure, List<ChatConversation>>> getConversations({
    int pageSize = 20,
    int pageNumber = 1,
  }) => conversationsQueue.removeAt(0).future;

  @override
  Future<Either<Failure, ChatMessage>> sendMessage({
    required String conversationId,
    required String content,
  }) async {
    sendCalls++;
    return sendResult!;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

ChatConversation _conversation(String id) => ChatConversation(
  id: id,
  otherUserId: 'u-$id',
  otherUserName: 'User $id',
  unreadCount: 0,
  isOnline: false,
  createdAt: DateTime(2026, 1, 1),
);

ChatMessage _message(String id, String content) => ChatMessage(
  id: id,
  conversationId: 'c1',
  senderId: 'u1',
  senderName: 'Ahmed',
  content: content,
  type: MessageType.text,
  sentAt: DateTime(2026, 1, 1),
  isRead: false,
  isEdited: false,
);

void main() {
  group('ChatCubit', () {
    test('Equatable states compare by value', () {
      final conv = _conversation('1');
      expect(ConversationsLoaded([conv]), equals(ConversationsLoaded([conv])));
      expect(const ChatError('err'), equals(const ChatError('err')));
    });

    test('drops stale conversation responses', () async {
      final repo = _FakeChatRepository();
      final first = Completer<Either<Failure, List<ChatConversation>>>();
      final second = Completer<Either<Failure, List<ChatConversation>>>();
      repo.conversationsQueue.addAll([first, second]);

      final cubit = ChatCubit(repository: repo);
      final call1 = cubit.loadConversations();
      final call2 = cubit.loadConversations();

      second.complete(Right([_conversation('new')]));
      await call2;
      first.complete(Right([_conversation('stale')]));
      await call1;

      expect(cubit.state, isA<ConversationsLoaded>());
      final loaded = cubit.state as ConversationsLoaded;
      expect(loaded.conversations.single.id, 'new');
      await cubit.close();
    });

    test('ignores CancelledFailure without emitting ChatError', () async {
      final repo = _FakeChatRepository();
      final completer = Completer<Either<Failure, List<ChatConversation>>>();
      repo.conversationsQueue.add(completer);

      final cubit = ChatCubit(repository: repo);
      final call = cubit.loadConversations();
      completer.complete(Left(CancelledFailure()));
      await call;

      expect(cubit.state, isA<ChatLoading>());
      await cubit.close();
    });

    test(
      'sendMessage emits immutable list copy and ignores blank text',
      () async {
        final repo = _FakeChatRepository()
          ..sendResult = Right(_message('m1', 'hello'));
        final cubit = ChatCubit(repository: repo);

        await cubit.sendMessage(conversationId: 'c1', content: '   ');
        expect(repo.sendCalls, 0);

        await cubit.sendMessage(conversationId: 'c1', content: 'hello');
        expect(repo.sendCalls, 1);
        expect(cubit.state, isA<MessagesLoaded>());
        final loaded = cubit.state as MessagesLoaded;
        expect(loaded.messages.single.id, 'm1');
        expect(
          () => loaded.messages.add(_message('m2', 'x')),
          throwsUnsupportedError,
        );
        await cubit.close();
      },
    );

    test('does not emit after close', () async {
      final repo = _FakeChatRepository();
      final completer = Completer<Either<Failure, List<ChatConversation>>>();
      repo.conversationsQueue.add(completer);

      final cubit = ChatCubit(repository: repo);
      final call = cubit.loadConversations();
      await cubit.close();
      completer.complete(Right([_conversation('1')]));
      await call;
    });
  });
}
