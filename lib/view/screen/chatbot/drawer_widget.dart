import 'package:caldice/config/constants/app_fonts.dart';
import 'package:caldice/view/custom/common_image_view_widget.dart';
import 'package:caldice/view/custom/my_text_widget.dart';
import 'package:flutter/material.dart';

import '../../../config/constants/app_colors.dart';
import '../../../generated/assets.dart';

class ChatHistoryDrawer extends StatelessWidget {
  const ChatHistoryDrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Colors.white,
        child: Column(
          children: [
            // Header with New Chat button
            SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  width: double.infinity,
                  height: 44,
                  padding: const EdgeInsets.all(12),
                  decoration: ShapeDecoration(
                    color: kPrimaryLightColor,
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        width: 1,
                        color: kPrimaryColor,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MyText(
                        text: "New Chat",
                        size: 14,
                        weight: FontWeight.w600,
                        color: kPrimaryColor,
                      ),
                      CommonImageView(svgPath: Assets.svgNewChat,)
                    ],
                  ),
                ),
              ),
            ),

            // Chat history list
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  // Yesterday section
                  _buildSectionHeader('Yesterday'),
                  const SizedBox(height: 6),
                  _buildChatItem('Quick dinner under 15 minutes...'),
                  _buildChatItem('Healthy vegetarian lunch ideas...'),
                  _buildChatItem('Dessert with only 3 ingredients...'),
                  const SizedBox(height: 10),
                  _buildSectionHeader('Last Week'),
                  const SizedBox(height: 6),
                  _buildChatItem('Budget-friendly meals under \$5...'),
                  _buildChatItem('Italian pasta recipe with mushr...'),
                  _buildChatItem('Kid-friendly breakfast ideas and...'),
                  _buildChatItem('High protein recipes for gym di...'),
                  _buildChatItem('Indian curry without diary and...'),
                  _buildChatItem('Italian pasta recipe with mushr...'),
                  _buildChatItem('Italian pasta recipe with mushr...'),
                  _buildChatItem('High protein recipes for gym di...'),
                  _buildChatItem('Kid-friendly breakfast ideas and...'),
                  _buildChatItem('Italian pasta recipe with mushr...'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 5, bottom: 5),
      child: Text(
        title,
        style: TextStyle(
          color: kTextColor,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          fontFamily: AppFonts.satoshi,
        ),
      ),
    );
  }

  Widget _buildChatItem(String title) {
    return InkWell(
      onTap: () {
        // Handle chat selection
      },
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric( horizontal: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                color: kBlackColor,
                fontSize: 14,
                fontWeight: FontWeight.w600,
                fontFamily: AppFonts.satoshi,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Divider(thickness: 0.5,),
            ),
          ],
        ),
      ),
    );
  }
}

