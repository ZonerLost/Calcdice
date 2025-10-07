import 'package:caldice/config/constants/app_fonts.dart';
import 'package:caldice/config/constants/app_sizes.dart';
import 'package:caldice/view/custom/common_image_view_widget.dart';
import 'package:caldice/view/custom/my_button.dart';
import 'package:caldice/view/custom/my_text_widget.dart';
import 'package:caldice/view/screen/subscriptions/subscription_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../config/constants/app_colors.dart';
import '../../../generated/assets.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment(0.50, -0.00),
            end: Alignment(0.50, 1.00),
            colors: [const Color(0xFFFFEDE5), const Color(0xFFF4F4F4)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: AppSizes.DEFAULT,
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topRight,
                    child: GestureDetector(
                      onTap: (){
                        Get.back();
                      },
                        child: Icon(Icons.close))),
                CommonImageView(imagePath: Assets.imagesPremiumPlan,height: 140,),
                SizedBox(height: 10,),
                MyText(
                  text: "Premium Plans",
                  size: 24,
                  weight: FontWeight.w700,
                  color: kBlackColor,
                ),
                SizedBox(height: 8,),
                MyText(
                  text: 'We offer affordable and provide amazing\nbenefits that will surely help you bet better.',
                  size: 14,
                  weight: FontWeight.w500,
                  textAlign: TextAlign.center,
                  color: kTextColor,
                ),
                SizedBox(height: 10,),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          SizedBox(height: 32,),
                          _buildFeatureRow("Ads Free Experience"),
                          SizedBox(height: 20,),
                          _buildFeatureRow("Unlimited AI Usage"),
                          SizedBox(height: 20,),
                          _buildFeatureRow("Access to the Special\ndishes"),
                          SizedBox(height: 20,),
                          _buildFeatureRow("Downloadable meal plans"),
                          SizedBox(height: 20,),
                          _buildFeatureRow("Mini Games / Basic Filters"),
                        ],
                      ),
                    ),
                    Container(
                      width: 72,
                      padding: EdgeInsets.symmetric(vertical: 8,horizontal: 12),
                      child: Column(
                        children: [
                          MyText(
                            text: "Free",
                            size: 14,
                            weight: FontWeight.w600,
                            letterSpacing: -0.24,
                            color: kBlackColor,
                          ),
                          SizedBox(height: 13,),
                          MyText(
                            text: "✅",
                          ),
                          SizedBox(height: 20,),
                          MyText(
                            text: "❌",
                          ),
                          SizedBox(height: 25,),
                          MyText(
                            text: "❌",
                          ),
                          SizedBox(height: 35,),
                          MyText(
                            text: "❌",
                          ),
                          SizedBox(height: 20,),
                          MyText(
                            text: "❌",
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 5,),
                    Container(
                      width: 72,
                      padding: EdgeInsets.symmetric(vertical: 8,horizontal: 12),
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
                      child: Column(
                        children: [
                          MyText(
                            text: "Premium",
                            size: 14,
                            weight: FontWeight.w600,
                            letterSpacing: -0.24,
                            color: kPrimaryColor,
                          ),
                          SizedBox(height: 12,),
                          MyText(
                            text: "✅",
                          ),
                          SizedBox(height: 20,),
                          MyText(
                            text: "✅",
                          ),
                          SizedBox(height: 25,),
                          MyText(
                            text: "✅",
                          ),
                          SizedBox(height: 35,),
                          MyText(
                            text: "✅",
                          ),
                          SizedBox(height: 20,),
                          MyText(
                            text: "✅",
                          ),

                        ],
                      ),
                    )
                  ],
                ),
                SizedBox(height: 20,),
                MyText(
                  text: 'After free trial ends, You’ll be able to upgrade and\nenjoy all the access of the application.',
                  size: 12,
                  weight: FontWeight.w500,
                  textAlign: TextAlign.center,
                  color: kTextColor,
                ),
                SizedBox(height: 12,),
                MyButton(onTap: (){SubscriptionBottomSheet.selectPaymentMethod(context);}, buttonText: "Continue with free plan"),
                SizedBox(height: 12,),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'By clicking on subscribe you agree to our ',
                        style: TextStyle(
                          color: kTextColor,
                          fontSize: 12,
                          fontFamily: AppFonts.satoshi,
                          fontWeight: FontWeight.w500,
                          height: 1.50,
                          letterSpacing: -0.18,
                        ),
                      ),
                      TextSpan(
                        text: 'Terms &\nConditions ',
                        style: TextStyle(
                          color: kPrimaryColor,
                          fontSize: 12,
                          fontFamily: AppFonts.satoshi,
                          fontWeight: FontWeight.w700,
                          height: 1.50,
                          letterSpacing: -0.18,
                        ),
                      ),
                      TextSpan(
                        text: 'and',
                        style: TextStyle(
                          color: kTextColor,
                          fontSize: 12,
                          fontFamily: AppFonts.satoshi,
                          fontWeight: FontWeight.w500,
                          height: 1.50,
                          letterSpacing: -0.18,
                        ),
                      ),
                      TextSpan(
                        text: ' Privacy Policy',
                        style: TextStyle(
                          color: kPrimaryColor,
                          fontSize: 12,
                          fontFamily: AppFonts.satoshi,
                          fontWeight: FontWeight.w700,
                          height: 1.50,
                          letterSpacing: -0.18,
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                )



              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureRow(String text) {
    return Row(
      children: [
         CommonImageView(
          svgPath: Assets.svgStar,
        ),
        const SizedBox(width: 10),
        MyText(
          text: text,
          size: 14,
          weight: FontWeight.w600,
          color: kBlackColor,
        ),
      ],
    );
  }

}
