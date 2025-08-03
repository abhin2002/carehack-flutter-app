// File: chat_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../services/chat_service.dart';
import '../theme/app_theme.dart';
import 'dart:async';
import 'package:speech_to_text/speech_to_text.dart' as stt;

class ChatScreen extends StatefulWidget {
  const ChatScreen({Key? key}) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> with TickerProviderStateMixin {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  // Speech to text
  late stt.SpeechToText _speech;
  bool _isListening = false;
  String _lastRecognizedWords = '';

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _speech = stt.SpeechToText();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final chatService = Provider.of<ChatService>(context, listen: false);
      if (!chatService.isConnected) {
        chatService.connect();
      }
      _fadeController.forward();
      _slideController.forward();

      chatService.addListener(() {
        if (chatService.messages.isNotEmpty) {
          Timer(const Duration(milliseconds: 100), _scrollToBottom);
        }
      });
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    final chatService = Provider.of<ChatService>(context, listen: false);
    chatService.sendMessage(text);
    _messageController.clear();
    Timer(const Duration(milliseconds: 100), _scrollToBottom);
  }

  void _listen() async {
    if (!_isListening) {
      bool available = await _speech.initialize();
      if (available) {
        setState(() => _isListening = true);
        _speech.listen(
          onResult: (val) {
            setState(() {
              _lastRecognizedWords = val.recognizedWords;
              _messageController.text = _lastRecognizedWords;
            });
            if (val.hasConfidenceRating && val.confidence > 0) {
              // Optionally, you can auto-send on confidence
            }
          },
          listenFor: const Duration(seconds: 10),
          pauseFor: const Duration(seconds: 2),
          localeId: 'en_US',
          cancelOnError: true,
          partialResults: true,
        );
      }
    } else {
      setState(() => _isListening = false);
      _speech.stop();
      if (_messageController.text.trim().isNotEmpty) {
        _sendMessage();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Force light mode for chat screen
    // final isDarkMode = false;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Consumer<ChatService>(
          builder: (context, chatService, _) {
            return Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: chatService.isConnected ? Colors.green : Colors.red,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Health Assistant',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textPrimaryLight,
                          )),
                      Text(chatService.connectionStatus,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontSize: 11,
                            color: AppTheme.textSecondaryLight,
                          )),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
        leading: IconButton(
          icon: Icon(CupertinoIcons.xmark, color: AppTheme.textPrimaryLight),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          Consumer<ChatService>(
            builder: (context, chatService, _) {
              return IconButton(
                icon: Icon(
                  chatService.isConnected
                      ? CupertinoIcons.refresh
                      : CupertinoIcons.wifi_slash,
                  color: AppTheme.textPrimaryLight,
                ),
                onPressed: () => chatService.isConnected
                    ? chatService.disconnect()
                    : chatService.connect(),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Consumer<ChatService>(
              builder: (context, chatService, _) {
                if (chatService.messages.isEmpty) {
                  return FadeTransition(
                    opacity: _fadeAnimation,
                    child: SlideTransition(
                      position: _slideAnimation,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(CupertinoIcons.sparkles,
                                size: 48, color: Colors.grey),
                            const SizedBox(height: 24),
                            Text('How are you feeling today?',
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  color: AppTheme.textPrimaryLight,
                                )),
                            const SizedBox(height: 12),
                            Text(
                              'I’m here to listen and support you.\nFeel free to share what’s on your mind.',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                height: 1.5,
                                color: AppTheme.textSecondaryLight,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(16),
                  itemCount: chatService.messages.length,
                  itemBuilder: (context, index) {
                    return FadeTransition(
                      opacity: _fadeAnimation,
                      child:
                          _MessageBubble(message: chatService.messages[index]),
                    );
                  },
                );
              },
            ),
          ),
          _MessageInput(
            controller: _messageController,
            onSend: _sendMessage,
            isListening: _isListening,
            onMic: _listen,
          ),
        ],
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  final ChatMessage message;

  const _MessageBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment:
            message.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!message.isUser)
            const CircleAvatar(
              backgroundColor: Color(0xFFE0E7EF),
              child:
                  Icon(CupertinoIcons.person_crop_circle, color: Colors.grey),
              radius: 18,
            ),
          if (!message.isUser) const SizedBox(width: 12),
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: message.isUser ? const Color(0xFFF1F5F9) : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFFE5E7EB),
                  width: 1.2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.text,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      height: 1.5,
                      color: AppTheme.textPrimaryLight,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _formatTime(message.timestamp),
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontSize: 11,
                      color: AppTheme.textSecondaryLight,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (message.isUser) const SizedBox(width: 12),
          if (message.isUser)
            const CircleAvatar(
              backgroundColor: Color(0xFFF1F5F9),
              child: Icon(CupertinoIcons.person_crop_circle_fill,
                  color: Colors.grey),
              radius: 18,
            ),
        ],
      ),
    );
  }

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }
}

class _MessageInput extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;
  final bool isListening;
  final VoidCallback onMic;

  const _MessageInput({
    required this.controller,
    required this.onSend,
    required this.isListening,
    required this.onMic,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF8FAFC),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFFE5E7EB),
                  width: 1.2,
                ),
              ),
              child: TextField(
                controller: controller,
                decoration: const InputDecoration(
                  hintText: 'Type your thoughts or questions...',
                  border: InputBorder.none,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                ),
                onSubmitted: (_) => onSend(),
                maxLines: null,
              ),
            ),
          ),
          const SizedBox(width: 8),
          // IconButton(
          //   icon: Icon(
          //       isListening ? CupertinoIcons.mic_fill : CupertinoIcons.mic),
          //   color: AppTheme.primaryLight,
          //   onPressed: onMic,
          // ),
          // const SizedBox(width: 8),
          GestureDetector(
            onTap: onSend,
            child: CircleAvatar(
              radius: 26,
              backgroundColor: AppTheme.primaryLight,
              child: const Icon(CupertinoIcons.paperplane_fill,
                  color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }
}
