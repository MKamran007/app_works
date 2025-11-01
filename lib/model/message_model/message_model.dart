class MessageModel {
  final String messageId;
  final String senderId;
  final String content;
  final String timestamp;
  final bool isRead;

  MessageModel({
    required this.messageId,
    required this.senderId,
    required this.content,
    required this.timestamp,
    this.isRead = false,
  });

  factory MessageModel.fromMap(String messageId, Map<dynamic, dynamic> map) {
    return MessageModel(
      messageId: messageId,
      senderId: map['senderId'] ?? '',
      content: map['content'] ?? '',
      timestamp: map['timestamp'] ?? DateTime.now().toIso8601String(),
      isRead: map['isRead'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'senderId': senderId,
      'content': content,
      'timestamp': timestamp,
      'isRead': isRead,
    };
  }
}