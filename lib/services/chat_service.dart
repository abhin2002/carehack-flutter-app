import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:flutter/foundation.dart';

class ChatMessage {
  final String id;
  final String text;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage({
    required this.id,
    required this.text,
    required this.isUser,
    required this.timestamp,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      id: json['id'] ?? DateTime.now().millisecondsSinceEpoch.toString(),
      text: json['text'] ?? '',
      isUser: json['isUser'] ?? false,
      timestamp: DateTime.tryParse(json['timestamp'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'isUser': isUser,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}

class ChatService extends ChangeNotifier {
  WebSocketChannel? _channel;
  bool _isConnected = false;
  List<ChatMessage> _messages = [];
  String _connectionStatus = 'Disconnected';

  bool get isConnected => _isConnected;
  List<ChatMessage> get messages => List.unmodifiable(_messages);
  String get connectionStatus => _connectionStatus;

  void connect() {
    try {
      _connectionStatus = 'Connecting...';
      notifyListeners();

      _channel = WebSocketChannel.connect(
        Uri.parse('ws://lt1rkszv-8000.inc1.devtunnels.ms/ws/chat'),
      );

      _channel!.stream.listen(
        (data) {
          _handleMessage(data);
        },
        onError: (error) {
          _handleError(error);
        },
        onDone: () {
          _handleDisconnection();
        },
      );

      _isConnected = true;
      _connectionStatus = 'Connected';
      notifyListeners();
    } catch (e) {
      _connectionStatus = 'Connection failed: $e';
      notifyListeners();
    }
  }

  void disconnect() {
    _channel?.sink.close();
    _channel = null;
    _isConnected = false;
    _connectionStatus = 'Disconnected';
    notifyListeners();
  }

  void sendMessage(String text) {
    if (!_isConnected || _channel == null) {
      return;
    }

    final message = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      isUser: true,
      timestamp: DateTime.now(),
    );

    _messages.add(message);
    notifyListeners();

    try {
      _channel!.sink.add(jsonEncode({
        'type': 'message',
        'text': text,
      }));
    } catch (e) {
      _handleError(e);
    }
  }

  void _handleMessage(dynamic data) {
    try {
      if (data is String) {
        // Try to parse as JSON first
        try {
          final jsonData = jsonDecode(data);

          // Handle structured JSON messages
          if (jsonData['type'] == 'message') {
            final message = ChatMessage(
              id: jsonData['id'] ??
                  DateTime.now().millisecondsSinceEpoch.toString(),
              text: jsonData['text'] ?? '',
              isUser: false,
              timestamp: DateTime.tryParse(jsonData['timestamp'] ?? '') ??
                  DateTime.now(),
            );

            _messages.add(message);
            notifyListeners();
            return;
          }
        } catch (jsonError) {
          // If JSON parsing fails, treat as plain text message
          if (kDebugMode) {
            print('JSON parsing failed, treating as plain text: $jsonError');
          }
        }

        // Handle plain text messages (fallback)
        final message = ChatMessage(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          text: data,
          isUser: false,
          timestamp: DateTime.now(),
        );

        _messages.add(message);
        notifyListeners();
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error handling message: $e');
        print('Raw data: $data');
      }
    }
  }

  void _handleError(dynamic error) {
    _isConnected = false;
    _connectionStatus = 'Error: $error';
    notifyListeners();
  }

  void _handleDisconnection() {
    _isConnected = false;
    _connectionStatus = 'Disconnected';
    notifyListeners();
  }

  void clearMessages() {
    _messages.clear();
    notifyListeners();
  }

  @override
  void dispose() {
    disconnect();
    super.dispose();
  }
}
