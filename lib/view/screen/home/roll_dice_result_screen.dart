import 'package:flutter/material.dart';

import '../../../config/constants/app_colors.dart';
import '../../../config/constants/app_sizes.dart';
import '../../../generated/assets.dart';
import '../../custom/common_image_view_widget.dart';
import '../../custom/my_button.dart';
import '../../custom/my_text_widget.dart';



class RollDiceResultScreen extends StatelessWidget {
  const RollDiceResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     // backgroundColor: Color(0xFFF7CE67),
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
                CommonImageView(imagePath: Assets.imagesSpinResult,height: 300,),
                Spacer(),
                MyText(
                  text: "Indian Famous \nChicken Biryani",
                  size: 32,
                  weight: FontWeight.w600,
                  color: kBlackColor,
                ),
                SizedBox(height: 8,),
                MyText(
                  text: "Amazing Luck! It’s time for the special\nIndian spicy biryani. Let’s just enjoy",
                  size: 14,
                  weight: FontWeight.w500,
                  color: Colors.black.withValues(alpha: 0.70),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 35,),
                Row(
                  children: [
                    Expanded(
                      child: MyButton(
                        onTap: (){},
                        buttonText: "Respin",
                        backgroundColor: kQuaternaryColor,
                        fontColor: kPrimaryColor,
                      ),
                    ),
                    SizedBox(width: 10,),
                    Expanded(
                      child: MyButton(
                        onTap: (){},
                        buttonText: "Done",
                      ),
                    ),
                  ],
                )

              ],
            ),
          ),
        ),
      ),
    );
  }
}
