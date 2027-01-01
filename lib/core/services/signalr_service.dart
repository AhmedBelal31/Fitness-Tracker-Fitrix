import 'package:signalr_netcore/signalr_client.dart';
import '../common_ui/widgets/app_logger.dart';
import '../networking/api_constants.dart';
import '../networking/token_manager.dart';

class SignalRService {
  static SignalRService? _instance;
  final TokenManager _tokenManager;
  HubConnection? _hubConnection;
  bool _isConnecting = false;

  SignalRService({TokenManager? tokenManager})
    : _tokenManager = tokenManager ?? TokenManager.instance;

  static SignalRService get instance {
    _instance ??= SignalRService();
    return _instance!;
  }

  bool get isConnected => _hubConnection?.state == HubConnectionState.Connected;

  Future<void> connect() async {
    if (_isConnecting || isConnected) return;

    _isConnecting = true;
    try {
      final token = await _tokenManager.getAccessToken();
      if (token == null || token.isEmpty) {
        AppLogger.w('SignalR connect skipped: missing access token');
        return;
      }

      final options = HttpConnectionOptions(
        accessTokenFactory: () async =>
            await _tokenManager.getAccessToken() ?? '',
        logMessageContent: false,
        skipNegotiation: false,
        transport: HttpTransportType.WebSockets,
      );

      _hubConnection = HubConnectionBuilder()
          .withUrl(ApiEndpoints.chatHubUrl, options: options)
          .withAutomaticReconnect(retryDelays: const [2000, 5000, 10000, 30000])
          .build();

      _hubConnection!.onclose(({error}) {
        AppLogger.w('SignalR connection closed', error: error);
      });

      _hubConnection!.onreconnecting(({error}) {
        AppLogger.w('SignalR reconnecting', error: error);
      });

      _hubConnection!.onreconnected(({connectionId}) {
        AppLogger.i('SignalR reconnected');
      });

      await _hubConnection!.start();
      AppLogger.i('SignalR connected');
    } catch (e, stack) {
      AppLogger.e('SignalR connection error', error: e, stackTrace: stack);
    } finally {
      _isConnecting = false;
    }
  }

  Future<void> disconnect() async {
    final connection = _hubConnection;
    if (connection == null) return;
    _hubConnection = null;

    connection.off('ReceiveMessage');
    connection.off('MessageRead');

    try {
      await connection.stop();
      AppLogger.i('SignalR disconnected');
    } catch (e, stack) {
      AppLogger.e('SignalR disconnect error', error: e, stackTrace: stack);
    }
  }

  void onReceiveMessage(void Function(Map<String, dynamic>) callback) {
    if (!isConnected) return;

    _hubConnection?.off('ReceiveMessage');
    _hubConnection?.on('ReceiveMessage', (arguments) {
      if (arguments == null || arguments.isEmpty) return;
      final first = arguments.first;
      if (first is Map<String, dynamic>) {
        callback(first);
      } else {
        AppLogger.w('SignalR ReceiveMessage payload was not a Map');
      }
    });
  }

  void onMessageRead(void Function(String messageId) callback) {
    if (!isConnected) return;

    _hubConnection?.off('MessageRead');
    _hubConnection?.on('MessageRead', (arguments) {
      if (arguments == null || arguments.isEmpty) return;
      final first = arguments.first;
      if (first is String) {
        callback(first);
      } else {
        AppLogger.w('SignalR MessageRead payload was not a String');
      }
    });
  }

  Future<void> joinConversation(String conversationId) async {
    if (!isConnected) return;
    const methodNames = [
      'JoinConversation',
      'JoinRoom',
      'SubscribeToConversation',
    ];
    await _invokeFirstSupported(methodNames, conversationId);
  }

  Future<void> leaveConversation(String conversationId) async {
    if (!isConnected) return;
    const methodNames = [
      'LeaveConversation',
      'LeaveRoom',
      'UnsubscribeFromConversation',
    ];
    await _invokeFirstSupported(methodNames, conversationId);
  }

  Future<void> _invokeFirstSupported(
    List<String> methodNames,
    String conversationId,
  ) async {
    for (final methodName in methodNames) {
      try {
        await _hubConnection?.invoke(
          methodName,
          args: <Object>[conversationId],
        );
        return;
      } catch (_) {}
    }
    AppLogger.w('SignalR no matching hub method found');
  }
}
