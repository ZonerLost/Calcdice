import 'package:caldice/view/screen/auth/create_account_screen.dart';
import 'package:caldice/view/screen/auth/forget_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../config/constants/app_colors.dart';
import '../../../config/constants/app_fonts.dart';
import '../../../config/constants/app_sizes.dart';
import '../../../generated/assets.dart';
import '../../custom/common_image_view_widget.dart';
import '../../custom/custom_checkbox_widget.dart';
import '../../custom/my_button.dart';
import '../../custom/my_text_widget.dart';
import '../../custom/my_textfeild.dart';
import '../bottom_nav_bar/bottom_nav_bar_screen.dart';



class LoginScreen extends StatelessWidget {
   LoginScreen({super.key});


  final email = "".obs;
  final password = "".obs;
  final _formKey = GlobalKey<FormState>();
  final isChecked = false.obs;
   final RxnString errorMessage = RxnString();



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
                Get.to(()=>CreateAccountScreen());
              },
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Don’t have an Account?',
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
                        fontFamily:AppFonts.satoshi,
                        fontWeight: FontWeight.w600,
                        height: 1,
                        letterSpacing: -0.07,
                      ),
                    ),
                    TextSpan(
                      text: 'Register',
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
                  //SizedBox(height: 15),
                  CommonImageView(imagePath: Assets.imagesLogo, height: 120),
                  SizedBox(height: 15),
                  MyText(
                    text: "Login to your account",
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
                    onChanged: (val) {
                      password.value = val;
                      if (val.length < 6) {
                        errorMessage.value = "Invalid Password";
                      } else {
                        errorMessage.value = null;
                      }
                    },
                    hint: "create your password",
                    marginBottom: 5,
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
                  Align(
                    alignment: Alignment.topRight,
                    child: GestureDetector(
                      onTap: (){
                        Get.to(()=> ForgetScreen());
                      },
                      child: MyText(
                        text: "Forgot Password?",
                        size: 16,
                        color: kPrimaryColor,
                      ),
                    ),
                  ),
                  SizedBox(height: 70),
                  TermsCheckbox(
                    text: "Remember me",
                    textcolor: Colors.black,
                    onChanged: (bool value) {
                      print("Checkbox is: $value");
                      // you can save this value in a variable or controller
                    },
                  ),
                  SizedBox(height: 20),
                  Obx(() {
                    return MyButton(
                      backgroundColor:
                          email.isNotEmpty &&
                          password.isNotEmpty
                          ? kPrimaryColor
                          : kPrimaryColor.withOpacity(0.3),
                      onTap: () {
                        if(email.isNotEmpty &&
                            password.isNotEmpty){
                          Get.to(BottomNavBarScreen());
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
