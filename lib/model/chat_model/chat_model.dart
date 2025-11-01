class RecentChatModel {
  final String chatId;
  final String otherUserId;
  final String displayName;
  final String displayProfileImage;
  final String lastMessage;
  final int unreadMessageCount;
  final String lastMessageTime;

  RecentChatModel({
    required this.chatId,
    required this.otherUserId,
    required this.displayName,
    required this.displayProfileImage,
    required this.lastMessage,
    required this.unreadMessageCount,
    required this.lastMessageTime,
  });

  factory RecentChatModel.fromMap(String chatId, Map map, String currentUserId) {
    // Extract participants
    final Map participants = map['participants'] ?? {};

    // Find the other user's ID
    final otherUserId = participants.keys
        .firstWhere((id) => id != currentUserId, orElse: () => '');

    return RecentChatModel(
      chatId: chatId,
      otherUserId: otherUserId,
      // Use the other user's name and profile image dynamically
      displayName: participants[otherUserId] is Map
          ? participants[otherUserId]['name'] ?? ''
          : map['name'] ?? '',
      displayProfileImage: participants[otherUserId] is Map
          ? participants[otherUserId]['profileImage'] ?? ''
          : map['profileImage'] ?? '',
      lastMessage: map['lastMessage'] ?? '',
      unreadMessageCount: map['unreadMessageCount'] ?? 0,
      lastMessageTime: map['lastMessageTime'] ?? DateTime.now().toIso8601String(),
    );
  }
}