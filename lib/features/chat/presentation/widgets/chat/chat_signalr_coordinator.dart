import '../../../../../core/common_ui/widgets/app_logger.dart';
import '../../../../../core/services/signalr_service.dart';
import '../../../data/models/chat_message.dart';

class ChatSignalRCoordinator {
  Future<void> connectAndJoin({
    required String? Function() activeConversationId,
    required void Function(ChatMessage message) onMessage,
  }) async {
    try {
      await SignalRService.instance.connect();
      if (!SignalRService.instance.isConnected) return;

      SignalRService.instance.onReceiveMessage((messageData) {
        final message = ChatMessage.fromJson(messageData);
        if (message.conversationId != activeConversationId()) return;
        onMessage(message);
      });

      final conversationId = activeConversationId();
      if (conversationId != null && conversationId.isNotEmpty) {
        await SignalRService.instance.joinConversation(conversationId);
      }
    } catch (e) {
      AppLogger.e('SignalR setup failed', error: e);
    }
  }

  Future<void> join(String conversationId) async {
    if (conversationId.isEmpty) return;
    await SignalRService.instance.joinConversation(conversationId);
  }

  void leave(String? conversationId) {
    if (conversationId != null && conversationId.isNotEmpty) {
      SignalRService.instance.leaveConversation(conversationId);
    }
  }
}
