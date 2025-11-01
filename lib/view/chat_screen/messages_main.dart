import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import '../../res/color/color.dart';
import '../../res/components/input_text_field/input_text_field.dart';
import '../../view_model/controllers/chat_controller/chat_controller.dart';
import 'chat_screen.dart';
import 'components/chat_tile_component.dart';


class MessagesMainScreen extends StatefulWidget {
  const MessagesMainScreen({super.key});

  @override
  State<MessagesMainScreen> createState() => _MessagesMainScreenState();
}

class _MessagesMainScreenState extends State<MessagesMainScreen> {
  final ChatController chatController = Get.put(ChatController());

  @override
  void initState() {
    super.initState();
    // Fetch recent chats when the screen initializes
    chatController. fetchRecentChats();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          "Chats",
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryTextTextColor,
          ),
        ),
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: InputTextField(
              label: "",
              myController: chatController.searchController,
              focusNode: chatController.searchFocusNode,
              onFieldSubmittedValue: (value) => chatController.searchChats(value),
              onChanged: (value) => chatController.searchChats(value),
              keyBoardType: TextInputType.text,
              obscureText: false,
              hint: " Search",
              onValidator: (value) => value.isEmpty ? "Search" : null,
            ),
          ),
          Obx(() {
            if (chatController.isLoading.value) {
              return Expanded(
                child: ListView.builder(
                  itemCount: 10,
                  itemBuilder: (BuildContext context, int index) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Shimmer.fromColors(
                          baseColor: Colors.blueGrey.withOpacity(0.4),
                          highlightColor: Colors.blueGrey.withOpacity(0.06),
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: height * 0.005, horizontal: width * 0.02),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                CircleAvatar(
                                  backgroundColor: Colors.grey[300],
                                  radius: 30,
                                ),
                                SizedBox(width: width * .03),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: width * 0.7,
                                      height: height * 0.01,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: Colors.grey[300],
                                      ),
                                    ),
                                    SizedBox(height: height * 0.008),
                                    Container(
                                      width: width * 0.7,
                                      height: height * 0.01,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: Colors.grey[300],
                                      ),
                                    ),
                                    SizedBox(height: height * 0.008),
                                    Container(
                                      width: width * 0.4,
                                      height: height * 0.01,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: Colors.grey[300],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              );
            }

            /// Check if there are no chats
            if (chatController.recentChats.isEmpty) {
              return Expanded(
                child: Center(
                  child: Text(
                    "No recent chats",
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ),
              );
            }
            /// Display recent chats
            return Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                physics: const BouncingScrollPhysics(),
                itemCount: chatController.recentChats.length,
                itemBuilder: (context, index) {
                  final chat = chatController.recentChats[index];
                  return ChatTile(
                    chatId: chat.chatId,
                    profileImage: chat.displayProfileImage,
                    name: chat.displayName,
                    lastMessage: chat.lastMessage,
                    unreadMessageCount: chat.unreadMessageCount,
                    createdAt: _formatTimestamp(chat.lastMessageTime),
                    onTap: () {
                      // Navigate to chat screen with specific user details
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChatScreen(
                            currentUserId: chatController.currentUserId.value,
                            otherUserId: chat.otherUserId,
                            otherUserName: chat.displayName,
                            otherUserProfileImage: chat.displayProfileImage,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            );
          }),
        ],
      ),
    );
  }

  /// Helper method to format timestamp
  String _formatTimestamp(String timestamp) {
    try {
      final DateTime dateTime = DateTime.parse(timestamp);
      final Duration difference = DateTime.now().difference(dateTime);

      if (difference.inMinutes < 1) return 'Just now';
      if (difference.inHours < 1) return '${difference.inMinutes}m ago';
      if (difference.inDays < 1) return '${difference.inHours}h ago';
      return '${difference.inDays}d ago';
    } catch (e) {
      return '';
    }
  }
}
