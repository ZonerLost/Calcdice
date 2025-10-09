import 'package:caldice/config/constants/app_fonts.dart';
import 'package:caldice/config/constants/app_sizes.dart';
import 'package:caldice/view/custom/common_image_view_widget.dart';
import 'package:caldice/view/custom/my_button.dart';
import 'package:caldice/view/custom/my_text_widget.dart';
import 'package:caldice/view/custom/my_textfeild.dart';
import 'package:caldice/view/screen/auth/otp_verification_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:svg_flutter/svg.dart';

import '../../../config/constants/app_colors.dart';
import '../../../generated/assets.dart';
import '../../custom/custom_checkbox_widget.dart';
import 'login_screen.dart';

class CreateAccountScreen extends StatelessWidget {
  CreateAccountScreen({super.key});

  final name = "".obs;
  final email = "".obs;
  final password = "".obs;
  final _formKey = GlobalKey<FormState>();
  final isChecked = false.obs;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: AppSizes.DEFAULT,
          child: SizedBox(
            width: 335,
            child: GestureDetector(
              onTap: (){
                Get.to(()=> LoginScreen());
              },
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Already have an Account?',
                      style: TextStyle(
                        color: kTextColor,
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
                        color: Colors.white.withValues(alpha: 0.80),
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
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: AppSizes.DEFAULT,
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  //SizedBox(height: 10),
                  CommonImageView(imagePath: Assets.imagesLogo, height: 120),
                  SizedBox(height: 15),
                  MyText(
                    text: "Create Account!",
                    size: 24,
                    weight: FontWeight.w600,
                    color: kBlackColor,
                    fontFamily: 'Satoshi',
                  ),
                  SizedBox(height: 8),
                  MyText(
                    text: "Please enter the credentials to get started.",
                    size: 14,
                    weight: FontWeight.w600,
                    color: kTextColor,
                  ),
                  SizedBox(height: 25),
                  MyTextField(
                    onChanged: (val) => name.value = val,
                    hint: "Enter your full name",
                    suffix: Obx(
                      () => Padding(
                        padding: const EdgeInsets.all(14),
                        child: CommonImageView(
                          svgPath: name.value.isEmpty
                              ? Assets.svgName
                              : Assets.svgCorrect, // 👈 swap image
                        ),
                      ),
                    ),
                  ),
                  MyTextField(
                    onChanged: (val) => email.value = val,
                    hint: "enter your email address",
                    suffix: Obx(
                      () => Padding(
                        padding: const EdgeInsets.all(14),
                        child: CommonImageView(
                          svgPath: email.value.isEmpty
                              ? Assets.svgEmail
                              : Assets.svgCorrect, // 👈 swap image
                        ),
                      ),
                    ),
                  ),
                  MyTextField(
                    onChanged: (val) => password.value = val,
                    hint: "create your password",
                    suffix: Obx(
                      () => Padding(
                        padding: const EdgeInsets.all(14),
                        child: CommonImageView(
                          svgPath: password.value.isEmpty
                              ? Assets.svgPassword
                              : Assets.svgCorrect, // 👈 swap image
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 70),
                  Row(
                    children: [
                      CustomCheckBox(
                        onChanged: (bool value) {  },

                      ),
                      SizedBox(width: 8,),
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'I agree to the ',
                              style: TextStyle(
                                color: kBlackColor,
                                fontSize: 16,
                                fontFamily: AppFonts.satoshi,
                                fontWeight: FontWeight.w600,
                                height: 1,
                                letterSpacing: -0.07,
                              ),
                            ),
                            TextSpan(
                              text: 'Terms & Conditions',
                              style: TextStyle(
                                color: kPrimaryColor,
                                fontSize: 16,
                                fontFamily: 'Satoshi',
                                fontWeight: FontWeight.w600,
                                decoration: TextDecoration.underline,
                                decorationColor: kPrimaryColor,
                                height: 1,
                                letterSpacing: -0.07,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Obx(() {
                    return MyButton(
                      backgroundColor:
                          name.isNotEmpty &&
                              email.isNotEmpty &&
                              password.isNotEmpty
                          ? kPrimaryColor
                          : kPrimaryColor.withOpacity(0.3),
                      onTap: () {
                        if(name.isNotEmpty &&
                            email.isNotEmpty &&
                            password.isNotEmpty){
                          Get.to(OtpVerificationScreen());
                        }else{
                          Get.snackbar(
                            "Incomplete Information", // title
                            "Please fill all the fields", // message
                            snackPosition: SnackPosition.BOTTOM,
                            backgroundColor: Colors.red.withOpacity(0.8),
                            colorText: Colors.white,
                            margin: const EdgeInsets.all(12),
                            borderRadius: 8,
                            duration: const Duration(seconds: 2),
                          );
                        }
                      },
                      buttonText: "Continue",
                    );
                  }),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(child: Divider(thickness: 0.5)),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: MyText(
                          text: "or sign in",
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
                      color: kQuaternaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CommonImageView(svgPath: Assets.svgGoogle),
                        SizedBox(width: 10),
                        MyText(
                          text: "Continue with Google",
                          size: 16,
                          weight: FontWeight.w600,
                          color: kBlackColor,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
