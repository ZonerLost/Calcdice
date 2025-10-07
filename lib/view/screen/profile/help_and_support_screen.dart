import 'package:caldice/config/constants/app_sizes.dart';
import 'package:caldice/generated/assets.dart';
import 'package:caldice/view/custom/common_image_view_widget.dart';
import 'package:caldice/view/custom/custom_appbar.dart';
import 'package:caldice/view/custom/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../config/constants/app_colors.dart';



class HelpAndSupportScreen extends StatelessWidget {
  const HelpAndSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Help & Support",
      ),
      floatingActionButton: CommonImageView(imagePath: Assets.imagesChatIcon,height: 72,),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Padding(
          padding: AppSizes.DEFAULT,
          child: Column(
            children: [
              ExpandableTile(
                title: "Lorem ipsum dolor iust amet?",
                description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
              ),
              SizedBox(height: 10,),
              ExpandableTile(
                title: "Lorem ipsum dolor iust amet?",
                description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
              ),
              SizedBox(height: 10,),
              ExpandableTile(
                title: "Lorem ipsum dolor iust amet?",
                description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
              ),
              SizedBox(height: 10,),
              ExpandableTile(
                title: "Lorem ipsum dolor iust amet?",
                description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
              ),
              SizedBox(height: 10,),
              ExpandableTile(
                title: "Lorem ipsum dolor iust amet?",
                description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
              ),
              SizedBox(height: 10,),
              ExpandableTile(
                title: "Lorem ipsum dolor iust amet?",
                description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
              ),


            ],
          ),
        ),
      ),
    );
  }
}




class ExpandableTile extends StatelessWidget {
  final String title;
  final String description;

  ExpandableTile({
    super.key,
    required this.title,
    required this.description,
  });

  final RxBool isExpanded = false.obs; // reactive boolean

  @override
  Widget build(BuildContext context) {
    return Obx(() => Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: ShapeDecoration(
        color: kQuaternaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => isExpanded.value = !isExpanded.value,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
                Icon(
                  isExpanded.value ? Icons.add : Icons.add,
                  color: Colors.black,
                )
              ],
            ),
          ),
          if (isExpanded.value) ...[
            const SizedBox(height: 10),
            const Divider(thickness: 0.5),
            const SizedBox(height: 10),
            Text(
              description,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
          ]
        ],
      ),
    ));
  }
}
