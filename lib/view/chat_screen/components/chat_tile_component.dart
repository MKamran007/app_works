
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import '../../../res/color/color.dart';



class ChatTile extends StatefulWidget {
  final String chatId;
  final String profileImage;
  final String name;
  final String? lastMessage;
  final int unreadMessageCount;
  final String createdAt;
  final VoidCallback onTap;

  const ChatTile({
    super.key,
    required this.chatId,
    required this.profileImage,
    required this.name,
    this.lastMessage,
    required this.unreadMessageCount,
    required this.createdAt,
    required this.onTap,
  });

  @override
  State<ChatTile> createState() => _ChatTileState();
}

class _ChatTileState extends State<ChatTile> with SingleTickerProviderStateMixin {


  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 1;
    final width = MediaQuery.of(context).size.width * 1;
    return ListTile(
      onTap: widget.onTap,
      leading: CircleAvatar(
        radius: 25,
        backgroundColor: Colors.grey[200],
        child:  CachedNetworkImage(
          imageUrl: "https://ui-avatars.com/api/?name=${Uri.encodeComponent(widget.name)}&size=200&background=random",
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
              widget.name.isNotEmpty
                  ? widget.name[0].toUpperCase()
                  : "U",
              style: GoogleFonts.inter(
                fontSize: 32,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryColor,
              ),
            ),
          ),
        ),
      ),
      title: Text(
        widget.name,
        style: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color:AppColors.primaryTextTextColor,
        ),
      ),
      subtitle: Text(
        widget.lastMessage!,
        overflow: TextOverflow.ellipsis,
        maxLines: 2,
        style: GoogleFonts.montserrat(
          fontSize: 13,
          fontWeight: FontWeight.w400,
          color: AppColors.primaryTextTextColor,
        ),
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            widget.createdAt,
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: AppColors.secondaryTextColor,
            ),
          ),
          const SizedBox(height: 5),
          if (widget.unreadMessageCount != 0)
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: Color(0xffF04A4C),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Center(
                child: Text(
                  widget.unreadMessageCount.toString(),
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
