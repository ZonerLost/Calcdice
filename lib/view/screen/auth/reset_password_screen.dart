import 'package:caldice/view/screen/auth/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../config/constants/app_colors.dart';
import '../../../config/constants/app_fonts.dart';
import '../../../config/constants/app_sizes.dart';
import '../../../generated/assets.dart';
import '../../custom/common_image_view_widget.dart';
import '../../custom/custom_checkbox_widget.dart';
import '../../custom/my_button.dart';
import '../../custom/my_text_widget.dart';
import '../../custom/my_textfeild.dart';



class ResetPasswordScreen extends StatelessWidget {
   ResetPasswordScreen({super.key});

  final password = "".obs;
  final confirmPassword = "".obs;
  final _formKey = GlobalKey<FormState>();
  final isChecked = false.obs;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppSizes.DEFAULT,
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                //SizedBox(height: 25),
                CommonImageView(imagePath: Assets.imagesLogo, height: 120),
                SizedBox(height: 15),
                MyText(
                  text: "Reset Password?",
                  size: 24,
                  weight: FontWeight.w600,
                  color: kBlackColor,
                  fontFamily: 'Satoshi',
                ),
                SizedBox(height: 8),
                MyText(
                  text: "Please create your new password. Do not share with anyone in your friends circle.",
                  size: 14,
                  weight: FontWeight.w600,
                  color: kTextColor,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 25),
                MyTextField(
                  onChanged: (val) => password.value = val,
                  hint: "create new password",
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
                MyTextField(
                  onChanged: (val) => confirmPassword.value = val,
                  hint: "confirm new password",
                  marginBottom: 5,
                  suffix: Obx(
                        () => Padding(
                      padding: const EdgeInsets.all(14),
                      child: CommonImageView(
                        svgPath: confirmPassword.value.isEmpty
                            ? Assets.svgPassword
                            : Assets.svgCorrect, // 👈 swap image
                      ),
                    ),
                  ),
                ),
                Spacer(),
                Obx(() {
                  return MyButton(
                    backgroundColor:
                    confirmPassword.isNotEmpty &&
                        password.isNotEmpty
                        ? kPrimaryColor
                        : kPrimaryColor.withOpacity(0.3),
                    onTap: () {
                      Get.to(()=>LoginScreen());
                    },
                    buttonText: "Back to Login",
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
