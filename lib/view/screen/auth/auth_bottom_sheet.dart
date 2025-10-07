import 'package:caldice/view/custom/common_image_view_widget.dart';
import 'package:caldice/view/custom/my_button.dart';
import 'package:caldice/view/custom/my_text_widget.dart';
import 'package:caldice/view/screen/auth/login_screen.dart';
import 'package:caldice/view/screen/auth/reset_password_screen.dart';
import 'package:caldice/view/screen/complete_profile/complete_profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../config/constants/app_colors.dart';
import '../../../generated/assets.dart';

class AuthBottomSheet {
  static void accountCreated(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent, // make background transparent
      builder: (BuildContext context) {
        return Container(
          margin: const EdgeInsets.all(20), // ✅ margin around sheet
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CommonImageView(
                imagePath: Assets.imagesBsLogo,
                height: 150,
              ),
              SizedBox(height: 20,),
              MyText(
                text: "Account Created!",
                size: 24,
                weight: FontWeight.w600,
                color: kBlackColor,
              ),
              SizedBox(height: 8,),
              MyText(
                text: "You have successfully created your account. Enjoy the amazing features of the app.",
                size: 14,
                weight: FontWeight.w600,
                color: kTextColor,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20,),
              MyButton(onTap: (){
                Get.back();
                Get.to(()=>CompleteProfileScreen());
              }, buttonText: "Go the Home Page")
            ],
          ),
        );
      },
    );
  }



  static void accountForget(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent, // make background transparent
      builder: (BuildContext context) {
        return Container(
          margin: const EdgeInsets.all(20), // ✅ margin around sheet
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CommonImageView(
                imagePath: Assets.imagesMailSent,
                height: 150,
              ),
              SizedBox(height: 20,),
              MyText(
                text: "Mail Sent !",
                size: 24,
                weight: FontWeight.w600,
                color: kBlackColor,
              ),
              SizedBox(height: 8,),
              MyText(
                text: "We have sent an mail on your given email\naddress. Please verify and reset your\npassword.",
                size: 14,
                weight: FontWeight.w600,
                color: kTextColor,
                textAlign: TextAlign.center,
                lineHeight: 1.17,
              ),
              SizedBox(height: 20,),
              MyButton(onTap: (){
                Get.back();
                Get.to(()=>ResetPasswordScreen());
              }, buttonText: "Check mail")
            ],
          ),
        );
      },
    );
  }
}
