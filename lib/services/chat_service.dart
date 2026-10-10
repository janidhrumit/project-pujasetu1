import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/chat_message.dart';

class ChatService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  CollectionReference get _chatsCollection => _firestore.collection('chats');

  // Local fallback storage for messages & threads
  static final Map<String, List<ChatMessage>> _localMessages = {
    'chat_user_p1': [
      ChatMessage(
        id: 'msg_1',
        chatId: 'chat_user_p1',
        senderId: '2',
        senderName: 'Dhrumit Jani',
        receiverId: 'p1',
        receiverName: 'Pandit Yogeshbhai Jani',
        message: 'Namaste Pandit Ji! Pranam 🙏',
        timestamp: DateTime.now().subtract(const Duration(days: 1, hours: 4)),
        isRead: true,
      ),
      ChatMessage(
        id: 'msg_2',
        chatId: 'chat_user_p1',
        senderId: 'p1',
        senderName: 'Pandit Yogeshbhai Jani',
        receiverId: '2',
        receiverName: 'Dhrumit Jani',
        message: 'Kalyanamastu! How can I assist you with your upcoming Puja?',
        timestamp: DateTime.now().subtract(const Duration(days: 1, hours: 3, minutes: 50)),
        isRead: true,
      ),
      ChatMessage(
        id: 'msg_3',
        chatId: 'chat_user_p1',
        senderId: '2',
        senderName: 'Dhrumit Jani',
        receiverId: 'p1',
        receiverName: 'Pandit Yogeshbhai Jani',
        message: 'I have booked Shri Satyanarayan Puja for 15th August. Please let me know what Samagri items I should prepare.',
        timestamp: DateTime.now().subtract(const Duration(hours: 5)),
        isRead: true,
      ),
      ChatMessage(
        id: 'msg_4',
        chatId: 'chat_user_p1',
        senderId: 'p1',
        senderName: 'Pandit Yogeshbhai Jani',
        receiverId: '2',
        receiverName: 'Dhrumit Jani',
        message: 'Hari Om! Please keep fresh banana leaves, Panchamrut, flowers, and 5 types of fruits ready. I will bring the rest.',
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
        isRead: false,
      ),
    ],
    'chat_user_p2': [
      ChatMessage(
        id: 'msg_201',
        chatId: 'chat_user_p2',
        senderId: '2',
        senderName: 'Dhrumit Jani',
        receiverId: 'p2',
        receiverName: 'Pandit Sandipbhai Jani',
        message: 'Namaste Pandit Ji, is 9:00 AM auspicious for Vastu Puja?',
        timestamp: DateTime.now().subtract(const Duration(days: 2)),
        isRead: true,
      ),
      ChatMessage(
        id: 'msg_202',
        chatId: 'chat_user_p2',
        senderId: 'p2',
        senderName: 'Pandit Sandipbhai Jani',
        receiverId: '2',
        receiverName: 'Dhrumit Jani',
        message: 'Yes, 9:15 AM to 10:45 AM is Shubh Amrit Choghadiya. Perfect timing!',
        timestamp: DateTime.now().subtract(const Duration(days: 2, hours: -1)),
        isRead: true,
      ),
    ],
  };

  static final List<ChatThread> _localThreads = [
    ChatThread(
      chatId: 'chat_user_p1',
      userId: '2',
      userName: 'Dhrumit Jani',
      panditId: 'p1',
      panditName: 'Pandit Yogeshbhai Jani',
      panditPhoto: 'assets/images/pandit1.JPG',
      serviceName: 'Shri Satyanarayan Puja',
      lastMessage: 'Hari Om! Please keep fresh banana leaves, Panchamrut, flowers, and 5 types of fruits ready.',
      lastMessageTime: DateTime.now().subtract(const Duration(hours: 1)),
      unreadCount: 1,
    ),
    ChatThread(
      chatId: 'chat_user_p2',
      userId: '2',
      userName: 'Dhrumit Jani',
      panditId: 'p2',
      panditName: 'Pandit Sandipbhai Jani',
      panditPhoto: 'assets/images/pandit2.JPG',
      serviceName: 'Vastu Shanti Puja',
      lastMessage: 'Yes, 9:15 AM to 10:45 AM is Shubh Amrit Choghadiya. Perfect timing!',
      lastMessageTime: DateTime.now().subtract(const Duration(days: 2)),
      unreadCount: 0,
    ),
  ];

  /// Get generated or existing Chat ID between a User and a Pandit
  static String getChatId(String userId, String panditId) {
    return 'chat_${userId}_$panditId';
  }

  /// Send a chat message
  Future<ChatMessage> sendMessage({
    required String chatId,
    required String senderId,
    required String senderName,
    required String receiverId,
    required String receiverName,
    required String message,
  }) async {
    final msgId = 'msg_${Random().nextInt(900000) + 100000}';
    final chatMsg = ChatMessage(
      id: msgId,
      chatId: chatId,
      senderId: senderId,
      senderName: senderName,
      receiverId: receiverId,
      receiverName: receiverName,
      message: message,
      timestamp: DateTime.now(),
      isRead: false,
    );

    // Save locally
    _localMessages.putIfAbsent(chatId, () => []);
    _localMessages[chatId]!.add(chatMsg);

    // Update or create thread
    final threadIdx = _localThreads.indexWhere((t) => t.chatId == chatId);
    if (threadIdx != -1) {
      final old = _localThreads[threadIdx];
      _localThreads[threadIdx] = ChatThread(
        chatId: chatId,
        userId: old.userId,
        userName: old.userName,
        panditId: old.panditId,
        panditName: old.panditName,
        panditPhoto: old.panditPhoto,
        serviceName: old.serviceName,
        lastMessage: message,
        lastMessageTime: DateTime.now(),
        unreadCount: 0,
      );
    } else {
      _localThreads.insert(
        0,
        ChatThread(
          chatId: chatId,
          userId: senderId,
          userName: senderName,
          panditId: receiverId,
          panditName: receiverName,
          panditPhoto: 'assets/images/pandit1.JPG',
          serviceName: 'Puja Inquiry',
          lastMessage: message,
          lastMessageTime: DateTime.now(),
          unreadCount: 0,
        ),
      );
    }

    // Try Firestore asynchronously
    try {
      await _chatsCollection.doc(chatId).collection('messages').doc(msgId).set(chatMsg.toMap());
    } catch (_) {}

    return chatMsg;
  }

  /// Get messages for a chat thread
  Future<List<ChatMessage>> getMessages(String chatId) async {
    try {
      final snapshot = await _chatsCollection
          .doc(chatId)
          .collection('messages')
          .orderBy('timestamp', descending: false)
          .get();

      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs.map((doc) {
          final data = doc.data();
          return ChatMessage.fromMap(data);
        }).toList();
      }
    } catch (_) {}

    return _localMessages[chatId] ?? [];
  }

  /// Get active chat threads for a User or Pandit
  Future<List<ChatThread>> getChatThreads(String personId, {required bool isPandit}) async {
    final list = _localThreads.where((t) =>
      isPandit ? (t.panditId == personId || personId == 'p1') : (t.userId == personId || personId == '2')
    ).toList();
    list.sort((a, b) => b.lastMessageTime.compareTo(a.lastMessageTime));
    return list;
  }

  /// Resolve a thread by chatId
  static ChatThread? getChatThreadByChatId(String chatId) {
    try {
      return _localThreads.firstWhere((t) => t.chatId == chatId);
    } catch (_) {
      return null;
    }
  }
}
