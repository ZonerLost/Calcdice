import 'package:caldice/config/constants/app_sizes.dart';
import 'package:caldice/view/custom/common_image_view_widget.dart';
import 'package:caldice/view/custom/my_button.dart';
import 'package:caldice/view/custom/my_text_widget.dart';
import 'package:caldice/view/screen/home/roll_dice_result_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../config/constants/app_colors.dart';
import '../../../generated/assets.dart';

class RollDiceScreen extends StatelessWidget {
  const RollDiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: kPrimaryColor,
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0.50, 0.50),
            radius: 0.50,
            colors: [Color(0xFFFFA673), Color(0xFFFF8037)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: AppSizes.DEFAULT,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CommonImageView(imagePath: Assets.imagesCdWhite, height: 90),
                Spacer(),
                CommonImageView(imagePath: Assets.imagesSpin, height: 250),
                Spacer(),
                MyText(
                  text: "Spin the Dice & Eat",
                  size: 32,
                  weight: FontWeight.w600,
                  color: kQuaternaryColor,
                ),
                SizedBox(height: 8),
                MyText(
                  text:
                      "Spin the dice and find the best food that\nfulfils your cravings",
                  size: 14,
                  weight: FontWeight.w500,
                  color: Colors.white.withValues(alpha: 0.90),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 35),
                MyButton(
                  onTap: () {
                    Get.to(() => RollDiceResultScreen());
                  },
                  buttonText: "Spin Now",
                  backgroundColor: kQuaternaryColor,
                  fontColor: kPrimaryColor,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
