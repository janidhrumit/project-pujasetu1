import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/widgets/spiritual_gradient_background.dart';
import '../../../models/chat_message.dart';
import '../../../models/user_role.dart';
import '../../../services/chat_service.dart';
import '../../../services/notification_service.dart';
import '../../../theme/app_theme.dart';
import '../../auth/providers/auth_providers.dart';

class ChatDetailScreen extends ConsumerStatefulWidget {
  final Map<String, dynamic> chatArgs;

  const ChatDetailScreen({super.key, required this.chatArgs});

  @override
  ConsumerState<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends ConsumerState<ChatDetailScreen> {
  final ChatService _chatService = ChatService();
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  List<ChatMessage> _messages = [];
  bool _isLoading = true;
  Timer? _refreshTimer;

  late String _chatId;
  late String _panditId;
  late String _panditName;
  late String _panditPhoto;
  late String _userId;
  late String _userName;
  late String _serviceName;

  @override
  void initState() {
    super.initState();
    _initArgs();
    _loadMessages();
    _startLiveRefresh();
  }

  void _startLiveRefresh() {
    _refreshTimer = Timer.periodic(const Duration(seconds: 2), (_) {
      _pollMessages();
    });
  }

  Future<void> _pollMessages() async {
    final msgs = await _chatService.getMessages(_chatId);
    if (!mounted) return;

    if (msgs.length != _messages.length) {
      setState(() {
        _messages = msgs;
      });
      _scrollToBottom();
    }
  }

  void _initArgs() {
    final user = ref.read(authControllerProvider).user;

    _panditId = widget.chatArgs['panditId'] ?? 'p1';
    _panditName = widget.chatArgs['panditName'] ?? 'Pandit Yogeshbhai Jani';
    _panditPhoto = widget.chatArgs['panditPhoto'] ?? 'assets/images/pandit1.JPG';
    _userId = widget.chatArgs['userId'] ?? (user?.id ?? '2');
    _userName = widget.chatArgs['userName'] ?? (user?.name ?? 'Dhrumit Jani');
    _serviceName = widget.chatArgs['serviceName'] ?? 'Puja Service Inquiry';

    _chatId = widget.chatArgs['chatId'] ?? ChatService.getChatId(_userId, _panditId);
  }

  Future<void> _loadMessages() async {
    final msgs = await _chatService.getMessages(_chatId);
    if (mounted) {
      setState(() {
        _messages = msgs;
        _isLoading = false;
      });
      _scrollToBottom();
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _sendMessage([String? textOverride]) async {
    final text = textOverride ?? _messageController.text.trim();
    if (text.isEmpty) return;

    if (textOverride == null) {
      _messageController.clear();
    }

    final currentUser = ref.read(authControllerProvider).user;
    final isPandit = currentUser?.role == UserRole.pandit;

    final senderId = currentUser?.id ?? (isPandit ? _panditId : _userId);
    final senderName = currentUser?.name ?? (isPandit ? _panditName : _userName);
    final receiverId = isPandit ? _userId : _panditId;
    final receiverName = isPandit ? _userName : _panditName;

    final newMsg = await _chatService.sendMessage(
      chatId: _chatId,
      senderId: senderId,
      senderName: senderName,
      receiverId: receiverId,
      receiverName: receiverName,
      message: text,
    );

    // Trigger in-app notification to recipient
    NotificationService.addNotification(
      recipientId: receiverId,
      title: 'New message from $senderName',
      body: text,
      type: 'chat',
      payload: _chatId,
    );

    setState(() {
      _messages.add(newMsg);
    });

    _scrollToBottom();
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = ref.watch(authControllerProvider).user;
    final currentUserId = currentUser?.id ?? '2';
    final isPandit = currentUser?.role == UserRole.pandit;
    final displayTitle = isPandit ? _userName : _panditName;

    final quickTemplates = isPandit
        ? [
            'Namaste Yajman! Kalyanamastu 🙏',
            'Har Har Mahadev! Jai Shri Krishna 🕉️',
            'Yes, 9:15 AM is Shubh Muhurat ☀️',
            'I will bring special Puja Samagri 📦',
            'Puja vidhi is confirmed. Blessings! ✨',
          ]
        : [
            'Namaste Pandit Ji! Pranam 🙏',
            'Please share Samagri list 📦',
            'Is 9:00 AM auspicious? ☀️',
            'Har Har Mahadev 🕉️',
            'Thank you Pandit Ji! 🙏',
          ];

    return SpiritualGradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          titleSpacing: 0,
          title: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  _panditPhoto,
                  height: 38,
                  width: 38,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const CircleAvatar(
                    child: Icon(Icons.person, size: 20),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      displayTitle,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      _serviceName,
                      style: const TextStyle(fontSize: 11, color: AppColors.gold),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        body: Column(
          children: [
            /// MESSAGES LIST
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator(color: AppColors.saffron))
                  : _messages.isEmpty
                      ? const Center(
                          child: Text(
                            'Start a conversation...',
                            style: TextStyle(color: Colors.white54),
                          ),
                        )
                      : ListView.builder(
                          controller: _scrollController,
                          padding: const EdgeInsets.all(16),
                          itemCount: _messages.length,
                          itemBuilder: (context, index) {
                            final msg = _messages[index];
                            final isMe = msg.senderId == currentUserId ||
                                (isPandit && msg.senderId == _panditId) ||
                                (!isPandit && msg.senderId == _userId);

                            final timeStr =
                                '${msg.timestamp.hour.toString().padLeft(2, '0')}:${msg.timestamp.minute.toString().padLeft(2, '0')}';

                            return Align(
                              alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                              child: Container(
                                margin: const EdgeInsets.only(bottom: 10),
                                constraints: BoxConstraints(
                                  maxWidth: MediaQuery.of(context).size.width * 0.78,
                                ),
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                decoration: BoxDecoration(
                                  color: isMe ? AppColors.saffron : AppColors.cardDark,
                                  borderRadius: BorderRadius.only(
                                    topLeft: const Radius.circular(16),
                                    topRight: const Radius.circular(16),
                                    bottomLeft: Radius.circular(isMe ? 16 : 4),
                                    bottomRight: Radius.circular(isMe ? 4 : 16),
                                  ),
                                  border: Border.all(
                                    color: isMe
                                        ? Colors.amberAccent.withValues(alpha: 0.4)
                                        : AppColors.border.withValues(alpha: 0.5),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(alpha: 0.2),
                                      blurRadius: 6,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment:
                                      isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      msg.message,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: isMe ? FontWeight.w600 : FontWeight.normal,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      timeStr,
                                      style: TextStyle(
                                        color: isMe ? Colors.white70 : Colors.white38,
                                        fontSize: 10,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
            ),

            /// QUICK MESSAGES CHIPS
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: quickTemplates.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final template = quickTemplates[index];
                  return ActionChip(
                    backgroundColor: AppColors.cardDark,
                    side: BorderSide(color: AppColors.saffron.withValues(alpha: 0.4)),
                    label: Text(
                      template,
                      style: const TextStyle(color: Colors.white70, fontSize: 11),
                    ),
                    onPressed: () => _sendMessage(template),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),

            /// INPUT BOX
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.cardDark,
                border: Border(
                  top: BorderSide(color: AppColors.border.withValues(alpha: 0.5)),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: 'Type your message...',
                        hintStyle: const TextStyle(color: Colors.white54, fontSize: 13),
                        fillColor: Colors.black26,
                        filled: true,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onSubmitted: (_) => _sendMessage(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () => _sendMessage(),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(
                        color: AppColors.saffron,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.send_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
