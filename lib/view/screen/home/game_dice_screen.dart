import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../config/constants/app_colors.dart';
import '../../../config/constants/app_sizes.dart';
import '../../../generated/assets.dart';
import '../../custom/common_image_view_widget.dart';
import '../../custom/my_button.dart';
import '../../custom/my_text_widget.dart';
import 'game_dice_result_screen.dart';




class GameDiceScreen extends StatelessWidget {
  const GameDiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0.50, 0.50),
            radius: 0.50,
            colors: [ Color(0xFFF7CE67),  Color(0xFFF2BC38)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: AppSizes.DEFAULT,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CommonImageView(imagePath: Assets.imagesCdWhite,height: 90,),
                Spacer(),
                CommonImageView(imagePath: Assets.imagesGameSpin,height: 300,),
                Spacer(),
                MyText(
                  text: "Spin the Dice",
                  size: 32,
                  weight: FontWeight.w600,
                  color: kBlackColor,
                ),
                SizedBox(height: 8,),
                MyText(
                  text: "Spin the dice and find out who’s going to\npay the bill today!",
                  size: 14,
                  weight: FontWeight.w500,
                  color: kBlackColor,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 35,),
                MyButton(
                  onTap: (){
                    Get.to(()=>GameDiceResultScreen());
                  },
                  buttonText: "Spin Now",
                  backgroundColor: kQuaternaryColor,
                  fontColor: kBlackColor,
                )

              ],
            ),
          ),
        ),
      ),
    );
  }
}
