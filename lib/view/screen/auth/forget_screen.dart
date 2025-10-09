import 'package:caldice/config/constants/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../config/constants/app_colors.dart';
import '../../../config/constants/app_sizes.dart';
import '../../../generated/assets.dart';
import '../../custom/common_image_view_widget.dart';
import '../../custom/custom_checkbox_widget.dart';
import '../../custom/my_button.dart';
import '../../custom/my_text_widget.dart';
import '../../custom/my_textfeild.dart';
import 'auth_bottom_sheet.dart';

class ForgetScreen extends StatelessWidget {
  ForgetScreen({super.key});

  final email = "".obs;
  final _formKey = GlobalKey<FormState>();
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
               // SizedBox(height: 25),
                CommonImageView(imagePath: Assets.imagesLogo, height: 120),
                SizedBox(height: 15),
                MyText(
                  text: "Forgot Password?",
                  size: 24,
                  weight: FontWeight.w600,
                  color: kBlackColor,
                  fontFamily: 'Satoshi',
                ),
                SizedBox(height: 8),
                MyText(
                  text:
                      "Please enter the email address that start’s with k******@gmail.com",
                  size: 14,
                  weight: FontWeight.w600,
                  color: kTextColor,
                  textAlign: TextAlign.center,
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
                Spacer(),
                SizedBox(
                  width: 335,
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Back to',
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
                SizedBox(height: 8),
                Obx(() {
                  return MyButton(
                    backgroundColor: email.isNotEmpty
                        ? kPrimaryColor
                        : kPrimaryColor.withOpacity(0.3),
                    onTap: () {
                      AuthBottomSheet.accountForget(context);
                    },
                    buttonText: "Send Verification Link",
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
