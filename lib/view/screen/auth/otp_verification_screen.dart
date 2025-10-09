import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:pinput/pinput.dart';

import '../../../config/constants/app_colors.dart';
import '../../../config/constants/app_fonts.dart';
import '../../../config/constants/app_sizes.dart';
import '../../../generated/assets.dart';
import '../../custom/common_image_view_widget.dart';
import '../../custom/custom_animated_row.dart';
import '../../custom/my_button.dart';
import '../../custom/my_text_widget.dart';
import 'auth_bottom_sheet.dart';



class OtpVerificationScreen extends StatelessWidget {
   OtpVerificationScreen({super.key});

   final TextEditingController otpController = TextEditingController();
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
                //SizedBox(height: 25),
                CommonImageView(imagePath: Assets.imagesLogo, height: 120),
                SizedBox(height: 15),
                MyText(
                  text: "Verification Code",
                  size: 24,
                  weight: FontWeight.w600,
                  color: kBlackColor,
                  fontFamily: 'Satoshi',
                ),
                SizedBox(height: 8),
                MyText(
                  text: "We have sent a verification code on your email\naddress kev********@gmail.com",
                  size: 14,
                  weight: FontWeight.w600,
                  color: kTextColor,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 25),
                AnimatedRow(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Pinput(
                      length: 5,
                       controller: otpController,
                      defaultPinTheme: PinTheme(
                        width: 54,
                        height: 60,
                        textStyle: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w600,
                          fontFamily: AppFonts.satoshi,
                          color: kQuaternaryColor,
                        ),
                        decoration: BoxDecoration(
                          color: kQuaternaryColor, // Center color
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: kQuaternaryColor, width: 1),
                        ),
                        //margin: EdgeInsets.only(left: 8),
                      ),
                      focusedPinTheme: PinTheme(
                        width: 54,
                        height: 60,
                        textStyle: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w600,
                          fontFamily: AppFonts.satoshi,
                          color: kPrimaryColor,
                        ),
                        decoration: BoxDecoration(
                          color: kQuaternaryColor,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: kPrimaryColor, width: 1),
                        ),
                        // margin: EdgeInsets.only(left: 8),
                      ),
                      submittedPinTheme: PinTheme(
                        width: 54,
                        height: 60,
                        textStyle: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w600,
                          color: kPrimaryColor,
                          fontFamily: AppFonts.satoshi
                        ),
                        decoration: BoxDecoration(
                          color: kPrimaryLightColor,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: kPrimaryColor, width: 1),
                        ),
                        // margin: EdgeInsets.only(left: 8),
                      ),
                      onCompleted: (pin) {},

                    ),
                  ],
                ),
                Spacer(),
                SizedBox(
                  width: 335,
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Didn’t receive code?',
                          style: TextStyle(
                            color:  kTextColor,
                            fontSize: 16,
                            fontFamily:AppFonts.satoshi,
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
                          text: ' Resend Code',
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
                SizedBox(height: 8,),
                MyButton(onTap: (){
                  AuthBottomSheet.accountCreated(context);
                }, buttonText: "Continue"),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
