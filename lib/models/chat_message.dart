class ChatMessage {
  final String id;
  final String chatId;
  final String senderId;
  final String senderName;
  final String receiverId;
  final String receiverName;
  final String message;
  final DateTime timestamp;
  final bool isRead;

  ChatMessage({
    required this.id,
    required this.chatId,
    required this.senderId,
    required this.senderName,
    required this.receiverId,
    required this.receiverName,
    required this.message,
    required this.timestamp,
    this.isRead = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'chatId': chatId,
      'senderId': senderId,
      'senderName': senderName,
      'receiverId': receiverId,
      'receiverName': receiverName,
      'message': message,
      'timestamp': timestamp.toIso8601String(),
      'isRead': isRead,
    };
  }

  factory ChatMessage.fromMap(Map<String, dynamic> map) {
    return ChatMessage(
      id: map['id'] ?? '',
      chatId: map['chatId'] ?? '',
      senderId: map['senderId'] ?? '',
      senderName: map['senderName'] ?? '',
      receiverId: map['receiverId'] ?? '',
      receiverName: map['receiverName'] ?? '',
      message: map['message'] ?? '',
      timestamp: map['timestamp'] != null
          ? DateTime.parse(map['timestamp'])
          : DateTime.now(),
      isRead: map['isRead'] ?? false,
    );
  }
}

class ChatThread {
  final String chatId;
  final String userId;
  final String userName;
  final String panditId;
  final String panditName;
  final String panditPhoto;
  final String serviceName;
  final String lastMessage;
  final DateTime lastMessageTime;
  final int unreadCount;

  ChatThread({
    required this.chatId,
    required this.userId,
    required this.userName,
    required this.panditId,
    required this.panditName,
    required this.panditPhoto,
    required this.serviceName,
    required this.lastMessage,
    required this.lastMessageTime,
    this.unreadCount = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'chatId': chatId,
      'userId': userId,
      'userName': userName,
      'panditId': panditId,
      'panditName': panditName,
      'panditPhoto': panditPhoto,
      'serviceName': serviceName,
      'lastMessage': lastMessage,
      'lastMessageTime': lastMessageTime.toIso8601String(),
      'unreadCount': unreadCount,
    };
  }

  factory ChatThread.fromMap(Map<String, dynamic> map) {
    return ChatThread(
      chatId: map['chatId'] ?? '',
      userId: map['userId'] ?? '',
      userName: map['userName'] ?? '',
      panditId: map['panditId'] ?? '',
      panditName: map['panditName'] ?? '',
      panditPhoto: map['panditPhoto'] ?? 'assets/images/pandit1.JPG',
      serviceName: map['serviceName'] ?? 'General Inquiry',
      lastMessage: map['lastMessage'] ?? '',
      lastMessageTime: map['lastMessageTime'] != null
          ? DateTime.parse(map['lastMessageTime'])
          : DateTime.now(),
      unreadCount: map['unreadCount'] ?? 0,
    );
  }
}
