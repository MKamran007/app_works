import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import '../../model/message_model/message_model.dart';
import '../../res/color/color.dart';
import 'package:get/get.dart';
import '../../view_model/controllers/chat_controller/chat_controller.dart';

class ChatScreen extends StatefulWidget {
  final String currentUserId;
  final String otherUserId;
  final String otherUserName;
  final String otherUserProfileImage;

  const ChatScreen({
    super.key,
    required this.currentUserId,
    required this.otherUserId,
    required this.otherUserName,
    required this.otherUserProfileImage,
  });

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ChatController _chatController = Get.put(ChatController());
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  late String _chatRoomId;
  bool _isRoomInitialized = false;

  @override
  void initState() {
    super.initState();
    _initializeChatRoom();
  }

  Future<void> _initializeChatRoom() async {
    // Initialize chat room without creating it immediately
    _chatRoomId = _chatController.generateChatRoomId(
        widget.currentUserId,
        widget.otherUserId
    );
    setState(() {
      _isRoomInitialized = true;
    });
  }

  void _sendMessage() async {
    if (_messageController.text.trim().isEmpty) return;

    final message = MessageModel(
      messageId: '',
      senderId: widget.currentUserId,
      content: _messageController.text.trim(),
      timestamp: DateTime.now().toIso8601String(),
      isRead: false,
    );

    await _chatController.sendMessage(
      _chatRoomId,
      message,
      otherUserId: widget.otherUserId,
      otherUserName: widget.otherUserName,
      otherUserProfileImage: widget.otherUserProfileImage,
    );
    _messageController.clear();

    // Scroll to bottom of the list
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    if (!_isRoomInitialized) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            CachedNetworkImage(
              imageUrl: "https://ui-avatars.com/api/?name=${Uri.encodeComponent(widget.otherUserName)}&size=200&background=random",
              imageBuilder: (context, imageProvider) => CircleAvatar(
                radius: 25,
                backgroundImage: imageProvider,
                backgroundColor: Colors.transparent,
              ),
              placeholder: (context, url) => Shimmer.fromColors(
                baseColor: Colors.blueGrey.withOpacity(0.4),
                highlightColor: Colors.blueGrey.withOpacity(0.06),
                child: CircleAvatar(
                  backgroundColor: Colors.grey[300],
                  radius: 25,
                ),
              ),
              errorWidget: (context, url, error) => CircleAvatar(
                radius: 25,
                backgroundColor: AppColors.primaryColor.withOpacity(0.2),
                child: Text(
                  widget.otherUserName.isNotEmpty
                      ? widget.otherUserName[0].toUpperCase()
                      : "U",
                  style: GoogleFonts.inter(
                    fontSize: 32,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
            ),
            SizedBox(width: width * 0.04),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.otherUserName,
                  style: GoogleFonts.roboto(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryTextTextColor,
                  ),
                ),
                Text(
                  "@${widget.otherUserName}".toLowerCase(), 
                  style: GoogleFonts.roboto(
                    fontSize: 9,
                    fontWeight: FontWeight.w300,
                    color: AppColors.primaryTextTextColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Divider(color: Colors.grey.shade300, thickness: 1),
            Expanded(
              child: StreamBuilder<List<MessageModel>>(
                stream: _chatController.getMessages(_chatRoomId),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return ListView.builder(
                        itemCount: 10,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5),
                            child: Column(
                              children: [
                                Shimmer.fromColors(
                                  baseColor: Colors.blueGrey.withOpacity(0.4),
                                  highlightColor: Colors.blueGrey.withOpacity(0.06),
                                  child: SizedBox(
                                    height: height * 0.1,
                                    child: Container(
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.only(topRight: Radius.circular(10), bottomRight: Radius.circular(10), bottomLeft: Radius.circular(10)),
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 10,),
                                Shimmer.fromColors(
                                  baseColor: Colors.blueGrey.withOpacity(0.4),
                                  highlightColor: Colors.blueGrey.withOpacity(0.06),
                                  child: SizedBox(
                                    height: height * 0.1,
                                    child: Container(
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10), bottomLeft: Radius.circular(10)),
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                    });
                  }
                  final messages = snapshot.data!;
                  return ListView.builder(
                    controller: _scrollController,
                    reverse: true, // This is key
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final message = messages[index]; // Change back to normal indexing
                      final isSent = message.senderId == widget.currentUserId;
                      return Row(
                        mainAxisAlignment: isSent
                            ? MainAxisAlignment.end
                            : MainAxisAlignment.start,
                        children: [
                          Container(
                            margin: const EdgeInsets.symmetric(vertical: 5),
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                            constraints: BoxConstraints(
                                maxWidth: MediaQuery.of(context).size.width * 0.75
                            ),
                            decoration: BoxDecoration(
                              // color: isSent
                              //     ? AppColors.secondaryColor
                              //     : const Color(0xffE6E6E6),
                              gradient: isSent? AppColors.textGradient : AppColors.messageGradientGray ,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              message.content,
                              style: GoogleFonts.roboto(
                                  color: isSent? Colors.white : const Color(0xff2E2E2E),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
            Container(
              color: Colors.grey.shade200,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      style: GoogleFonts.poppins(fontSize: 15, color: Colors.black),
                      decoration: InputDecoration(
                        hintText: 'Write your message here...',
                        hintStyle: GoogleFonts.poppins(fontSize: 14, color: Colors.grey),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: _sendMessage,
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.send, color: Colors.white, size: 30),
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
