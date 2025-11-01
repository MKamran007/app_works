import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_database/firebase_database.dart';
import '../../../model/chat_model/chat_model.dart';
import '../../../model/message_model/message_model.dart';
import '../profile_controller/profile_controller.dart';

class ChatController extends GetxController {

  final DatabaseReference _chatRef = FirebaseDatabase.instance.ref('kami_services').child('chats');
  final DatabaseReference _messageRef = FirebaseDatabase.instance.ref('kami_services').child('messages');

  ProfileController profileController = Get.put(ProfileController());

  @override
  void onInit() {
    super.onInit();
    currentUserId.value = FirebaseAuth.instance.currentUser!.uid;
  }


  /// Generate consistent chat room ID

  String generateChatRoomId(String userId1, String userId2) {
    return userId1.compareTo(userId2) < 0
        ? '$userId1-$userId2'
        : '$userId2-$userId1';
  }

  Future<void> sendMessage(
      String chatRoomId,
      MessageModel message, {
        String? otherUserId,
        String? otherUserName,
        String? otherUserProfileImage,
      }) async {
    try {

      final chatRoomSnapshot = await _chatRef.child(chatRoomId).get();

      if (!chatRoomSnapshot.exists && otherUserId != null) {
        await _chatRef.child(chatRoomId).set({
          'participants': {
            message.senderId: {
              'name': profileController.userProfile.value!.name,
              'profileImage': profileController.userProfile.value!.profile.isNotEmpty ? profileController.userProfile.value!.profile : "https://media2.dev.to/dynamic/image/width=800%2Cheight=%2Cfit=scale-down%2Cgravity=auto%2Cformat=auto/https%3A%2F%2Fwww.gravatar.com%2Favatar%2F2c7d99fe281ecd3bcd65ab915bac6dd5%3Fs%3D250",
            },
            otherUserId: {
              'name': otherUserName ?? '',
              'profileImage': otherUserProfileImage ?? '',
            }
          },
          'createdAt': DateTime.now().toIso8601String(),
          'lastMessage': message.content,
          'lastMessageTime': message.timestamp,
        });
      }

      final newMessageRef = _messageRef.child(chatRoomId).push();
      await newMessageRef.set(message.toMap());

      await _chatRef.child(chatRoomId).update({
        'lastMessage': message.content,
        'lastMessageTime': message.timestamp,
      });

      debugPrint('Message sent successfully to chat room: $chatRoomId');
    } catch (e) {
      debugPrint('Error sending message: $e');
      rethrow;
    }
  }

  Stream<List<MessageModel>> getMessages(String chatRoomId) {
    return _messageRef.child(chatRoomId).onValue.map((event) {
      final Map<dynamic, dynamic>? messagesMap = event.snapshot.value as Map<dynamic, dynamic>?;

      if (messagesMap == null) return [];

      return messagesMap.entries.map((entry) {
        return MessageModel.fromMap(entry.key, entry.value);
      }).toList()
        ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
    });
  }

  Future<void> markAllMessagesAsRead(String chatRoomId, String currentUserId) async {
    try {
      final messagesRef = _messageRef.child(chatRoomId);
      final snapshot = await messagesRef.get();

      if (snapshot.exists) {
        Map<dynamic, dynamic> messagesMap = snapshot.value as Map<dynamic, dynamic>;

        messagesMap.forEach((key, message) async {
          if (message['senderId'] != currentUserId && message['isRead'] == false) {
            await messagesRef.child(key).update({'isRead': true});
          }
        });
      }
    } catch (e) {
      debugPrint('Error marking messages as read: $e');
    }
  }


  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();

  // Observables
  final RxBool isLoading = false.obs;
  final RxString currentUserId = ''.obs;
  final RxList<RecentChatModel> recentChats = <RecentChatModel>[].obs;
  final RxList<RecentChatModel> filteredChats = <RecentChatModel>[].obs;


  Future fetchRecentChats() async {
    try {
      isLoading.value = true;

      final snapshot = await _chatRef.get();
      if (snapshot.exists) {
        final Map chatsMap = snapshot.value as Map;
        recentChats.value = chatsMap.entries.where((entry) {
          final participants = (entry.value as Map)['participants'] as Map?;
          return participants != null && participants.containsKey(currentUserId.value);
        }).map((entry) {
          try {
            return RecentChatModel.fromMap(entry.key, entry.value as Map, currentUserId.value);
          } catch (e) {
            debugPrint('Error processing chat entry: $e');
            return null;
          }
        }).whereType<RecentChatModel>().toList();
        recentChats.sort((a, b) {
          try {
            return DateTime.parse(b.lastMessageTime).compareTo(DateTime.parse(a.lastMessageTime));
          } catch (e) {
            debugPrint('Error sorting chats: $e');
            return 0;
          }
        });
        filteredChats.value = recentChats;;
      } else {
        debugPrint('No chats found for user: ${currentUserId.value}');
        recentChats.clear();
        filteredChats.clear();
      }
    } catch (e) {
      debugPrint('Comprehensive error fetching recent chats: $e');
      recentChats.clear();
      filteredChats.clear();
    } finally {
      isLoading.value = false;
    }
  }

  void searchChats(String query) {
    if (query.isEmpty) {
      filteredChats.value = recentChats;
    } else {
      filteredChats.value = recentChats.where((chat) =>
      chat.displayName.toLowerCase().contains(query.toLowerCase()) ||
          chat.lastMessage.toLowerCase().contains(query.toLowerCase())
      ).toList();
    }
  }

  @override
  void onClose() {
    searchController.dispose();
    searchFocusNode.dispose();
    super.onClose();
  }

}