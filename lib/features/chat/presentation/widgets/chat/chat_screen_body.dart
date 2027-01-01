import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/common_ui/widgets/app_logger.dart';
import '../../../../../core/networking/token_manager.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../data/models/chat_message.dart';
import '../../cubits/chat_cubit.dart';
import 'chat_app_bar.dart';
import 'chat_input_bar.dart';
import 'chat_messages_panel.dart';
import 'chat_signalr_coordinator.dart';

class ChatScreenBody extends StatefulWidget {
  final String? conversationId;
  final String otherUserId;
  final String otherUserName;
  final String? otherUserImage;

  const ChatScreenBody({
    super.key,
    this.conversationId,
    required this.otherUserId,
    required this.otherUserName,
    this.otherUserImage,
  });

  @override
  State<ChatScreenBody> createState() => _ChatScreenBodyState();
}

class _ChatScreenBodyState extends State<ChatScreenBody> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final ChatSignalRCoordinator _signalR = ChatSignalRCoordinator();
  final List<ChatMessage> _localMessages = [];
  String? _currentUserId;
  String? _activeConversationId;
  bool _isUserIdLoaded = false;

  @override
  void initState() {
    super.initState();
    _activeConversationId = widget.conversationId;
    _initializeChat();
  }

  Future<void> _initializeChat() async {
    _currentUserId = await TokenManager.instance.getUserId();
    if (mounted) setState(() => _isUserIdLoaded = true);
    await _signalR.connectAndJoin(
      activeConversationId: () => _activeConversationId,
      onMessage: (message) {
        if (mounted) _addLocalMessage(message);
      },
    );
  }

  bool _isMyMessage(String senderId) =>
      _currentUserId != null &&
      _currentUserId!.toLowerCase().trim() == senderId.toLowerCase().trim();

  void _addLocalMessage(ChatMessage message) {
    if (!_localMessages.any((m) => m.id == message.id)) {
      setState(() => _localMessages.insert(0, message));
    }
    _scrollToBottom();
  }

  @override
  void dispose() {
    _signalR.leave(_activeConversationId);
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (!_scrollController.hasClients) return;
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _sendMessage() async {
    final content = _messageController.text.trim();
    if (content.isEmpty) return;
    _messageController.clear();
    final targetId = _activeConversationId ?? widget.otherUserId;

    try {
      await context.read<ChatCubit>().sendMessage(
        conversationId: targetId,
        content: content,
      );
      if (!mounted) return;
      final state = context.read<ChatCubit>().state;
      if (state is MessageSent && _activeConversationId == null) {
        setState(() => _activeConversationId = state.message.conversationId);
        await _signalR.join(_activeConversationId!);
      }
    } catch (e) {
      AppLogger.e('Failed to send message', error: e);
      if (!mounted) return;
      showChatErrorSnackBar(context, 'Failed to send message');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: ChatAppBar(
        otherUserName: widget.otherUserName,
        otherUserImage: widget.otherUserImage,
        showAvatar: _isUserIdLoaded,
      ),
      body: !_isUserIdLoaded
          ? const Center(
              child: CircularProgressIndicator(
                color: ColorsManager.primaryGreen,
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ChatMessagesPanel(
                    localMessages: _localMessages,
                    scrollController: _scrollController,
                    isMyMessage: _isMyMessage,
                    onMessageSent: _addLocalMessage,
                    onConversationLoaded: (id) {
                      if (_activeConversationId == null) {
                        setState(() => _activeConversationId = id);
                      }
                    },
                  ),
                ),
                ChatInputBar(
                  controller: _messageController,
                  onSend: _sendMessage,
                ),
              ],
            ),
    );
  }
}
