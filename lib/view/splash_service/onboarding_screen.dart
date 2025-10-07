import 'package:caldice/view/screen/auth/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../config/constants/app_colors.dart';
import '../../config/constants/app_fonts.dart';
import '../../config/constants/app_sizes.dart';
import '../../generated/assets.dart';
import '../custom/common_image_view_widget.dart';
import '../custom/my_button.dart';
import '../custom/my_text_widget.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(Assets.imagesOnboarding), // ✅ background image
            fit: BoxFit.cover, // cover whole screen
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: AppSizes.DEFAULT,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                MyText(
                  text: "Welcome to CalDice",
                  size: 28,
                  weight: FontWeight.w600,
                  color: kQuaternaryColor,
                ),
                SizedBox(height: 10,),
                MyText(
                  text: "From random picks to smart filters and AI recipes CalDice makes choosing what to eat easy and exciting.",
                  size: 14,
                  weight: FontWeight.w600,
                  color: kQuaternaryColor,
                  textAlign: TextAlign.center,
                  lineHeight: 1.29,
                ),
                SizedBox(height: 24,),
                MyButton(onTap: (){
                  Get.to(()=>LoginScreen());
                }, buttonText: "Continue with email"),
                SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(child: Divider(thickness: 0.5)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: MyText(
                        text: "or",
                        size: 14,
                        weight: FontWeight.w400,
                        color: kTextColor,
                      ),
                    ),
                    Expanded(child: Divider(thickness: 0.5)),
                  ],
                ),
                SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  height: 52,
                  decoration: ShapeDecoration(
                    color: kQuaternaryColor.withValues(alpha: 0.15),
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        width: 1,
                        color: kQuaternaryColor.withValues(alpha: 0.08),
                      ),
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                  child: Center(
                    child: MyText(
                      text: "Continue as guest",
                      size: 16,
                      weight: FontWeight.w600,
                      color: kQuaternaryColor,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  height: 52,
                  decoration: ShapeDecoration(
                    color: kQuaternaryColor.withValues(alpha: 0.15),
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        width: 1,
                        color: kQuaternaryColor.withValues(alpha: 0.08),
                      ),
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CommonImageView(svgPath: Assets.svgGoogle,),
                      SizedBox(width: 8,),
                      MyText(
                        text: "Continue with Google",
                        size: 16,
                        weight: FontWeight.w600,
                        color: kQuaternaryColor,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 30),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Already have an Account?',
                        style: TextStyle(
                          color: kQuaternaryColor,
                          fontSize: 16,
                          fontFamily: AppFonts.satoshi,
                          fontWeight: FontWeight.w600,
                          height: 1,
                          letterSpacing: -0.07,
                        ),
                      ),
                      TextSpan(
                        text: ' ',
                        style: TextStyle(
                          color: kQuaternaryColor.withValues(alpha: 0.80),
                          fontSize: 16,
                          fontFamily: AppFonts.satoshi,
                          fontWeight: FontWeight.w600,
                          height: 1,
                          letterSpacing: -0.07,
                        ),
                      ),
                      TextSpan(
                        text: 'Login',
                        style: TextStyle(
                          color: kPrimaryColor,
                          fontSize: 16,
                          fontFamily: AppFonts.satoshi,
                          fontWeight: FontWeight.w600,
                          height: 1,
                          letterSpacing: -0.07,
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
}

