import 'package:caldice/view/custom/common_image_view_widget.dart';
import 'package:caldice/view/custom/my_button.dart';
import 'package:caldice/view/custom/my_text_widget.dart';
import 'package:caldice/view/custom/my_textfeild.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../config/constants/app_colors.dart';
import '../../../generated/assets.dart';

class ProfileBottomSheet {
  static void cardInformation(BuildContext context) {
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
              MyText(
                text: "Account Created!",
                size: 24,
                weight: FontWeight.w600,
                color: kBlackColor,
              ),
              SizedBox(height: 8,),
              MyText(
                text: "Please enter the card information mention on your debit or credit card.",
                size: 14,
                weight: FontWeight.w600,
                color: kTextColor,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20,),
              MyTextField(
                label: "Card Number",
                hint: "**** - **** - **** - *",
                filledColor: Color(0xFFF4F4F4),
                suffix: Padding(
                  padding: const EdgeInsets.all(15),
                  child: CommonImageView(svgPath: Assets.svgLogosMastercard,),
                ),
              ),
              MyTextField(
                label: "Card Holder Name",
                hint: "e.g. kevin backer",
                filledColor: Color(0xFFF4F4F4),
              ),
              Row(
                children: [
                  Expanded(
                    child: MyTextField(
                      label: "Expiry Date",
                      hint: "MM/YYYY",
                      filledColor: Color(0xFFF4F4F4),
                    ),
                  ),
                  SizedBox(width: 10,),
                  Expanded(
                    child: MyTextField(
                      label: "CVV",
                      hint: "e.g. 123",
                      filledColor: Color(0xFFF4F4F4),
                    ),
                  ),
                ],
              ),
              MyButton(onTap: (){
                Get.back();
              }, buttonText: "Confirm")
            ],
          ),
        );
      },
    );
  }



  static void logoutAccount(BuildContext context) {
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
                imagePath: Assets.imagesLogout,
                height: 150,
              ),
              SizedBox(height: 20,),
              MyText(
                text: "Logout?",
                size: 24,
                weight: FontWeight.w600,
                color: kBlackColor,
              ),
              SizedBox(height: 8,),
              MyText(
                text: "Are you sure want to logout from this app?",
                size: 14,
                weight: FontWeight.w600,
                color: kTextColor,
                textAlign: TextAlign.center,
                lineHeight: 1.17,
              ),
              SizedBox(height: 20,),
              MyButton(onTap: (){
                Get.back();
              },
                buttonText: "Yes, Logout",
                radius: 10,
              )
            ],
          ),
        );
      },
    );
  }
}
