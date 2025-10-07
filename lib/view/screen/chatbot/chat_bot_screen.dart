import 'package:caldice/config/constants/app_sizes.dart';
import 'package:caldice/view/custom/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../config/constants/app_colors.dart';
import '../../../config/constants/app_fonts.dart';
import '../../../generated/assets.dart';
import '../../custom/common_image_view_widget.dart';
import '../../custom/my_text_widget.dart';
import '../../custom/my_textfeild.dart';
import 'drawer_widget.dart';

class ChatBotScreen extends StatelessWidget {
  ChatBotScreen({super.key});

  final RxBool isSelectedMessage = false.obs;
  final RxList<Map<String, dynamic>> messages = <Map<String, dynamic>>[].obs;
  final TextEditingController messageController = TextEditingController();

  void sendMessage() {
    final text = messageController.text.trim();
    if (text.isNotEmpty) {
      messages.add({
        "text": text,
        "isMe": true,
      });
      messageController.clear();

      // Simulate bot reply
      Future.delayed(const Duration(milliseconds: 500), () {
        messages.add({
          "text": "Hello! This is a Testing Reply!! Hello! This is a Testing Reply!! Hello! This is a Testing Reply!! Hello! This is a Testing Reply!!",
          "isMe": false,
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /*appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: false,
        backgroundColor: kQuaternaryColor,
        titleSpacing: 0,
        leading: Builder(
          builder: (context) => InkWell(
            onTap: () => Scaffold.of(context).openDrawer(),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: CommonImageView(svgPath: Assets.svgDrawer),
            ),
          ),
        ),
        title: MyText(
          text: "AI Assistant",
          size: 20,
          weight: FontWeight.w600,
          color: kBlackColor,
          fontFamily: AppFonts.satoshi,
        ),
      ),
      drawer: const ChatHistoryDrawer(),*/
      body: Column(
        children: [
          // Chat messages
          Expanded(
            child: Obx(() => ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[index];
                return GestureDetector(
                  onLongPress: () => isSelectedMessage.value = true,
                  child: ChatBubble(
                    message: msg["text"],
                    isMe: msg["isMe"],
                  ),
                );
              },
            )),
          ),

          // Input field + Send button
          SafeArea(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: ShapeDecoration(
                color: kQuaternaryColor,
                shape: RoundedRectangleBorder(
                  side: BorderSide(
                    width: 1,
                    color: Colors.white.withValues(alpha: 0.10),
                  ),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: MyTextField(
                      controller: messageController,
                      hint: "Type Here.......",
                      marginBottom: 0,
                      filledColor: Color(0x99F4F4F4) ,
                    ),
                  ),
                  const SizedBox(width: 10),
                  GestureDetector(
                    onTap: sendMessage,
                    child:  CommonImageView(
                      imagePath: Assets.imagesSend,
                      height: 42,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}








class ChatBubble extends StatelessWidget {
  final String message;
  final bool isMe;

  const ChatBubble({
    super.key,
    required this.message,
    required this.isMe,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min, // prevents taking full width
        crossAxisAlignment: CrossAxisAlignment.center,
        children: isMe
            ? [
          Flexible(
            child: _buildBubble(),
          ),
        ]
            : [
          Flexible(
            child: _buildBubble(),
          ),
        ],
      ),
    );
  }

  Widget _buildBubble() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 0),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      decoration: BoxDecoration(
        color: isMe ? kPrimaryColor : kQuaternaryColor,
        borderRadius: BorderRadius.circular(6),
        border: isMe
            ? null
            : Border.all(
          color: Colors.white.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment:
        isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          MyText(
            text: message,
            size: 14,
            weight: FontWeight.w600,
            color: isMe ? kQuaternaryColor : kBlackColor,
          ),
        ],
      ),
    );
  }
}