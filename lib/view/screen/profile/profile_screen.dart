import 'package:caldice/config/constants/app_sizes.dart';
import 'package:caldice/view/custom/common_image_view_widget.dart';
import 'package:caldice/view/custom/custom_appbar.dart';
import 'package:caldice/view/custom/my_text_widget.dart';
import 'package:caldice/view/screen/profile/account_setting_screen.dart';
import 'package:caldice/view/screen/profile/change_password_screen.dart';
import 'package:caldice/view/screen/profile/edit_profile_screen.dart';
import 'package:caldice/view/screen/profile/help_and_support_screen.dart';
import 'package:caldice/view/screen/profile/privacy_policy_screen.dart';
import 'package:caldice/view/screen/profile/profile_bottomSheet.dart';
import 'package:caldice/view/screen/profile/profile_subscription_screen.dart';
import 'package:caldice/view/screen/profile/spin_history_screen.dart';
import 'package:caldice/view/screen/profile/term_condition_screen.dart';
import 'package:caldice/view/screen/subscriptions/subscription_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../config/constants/app_colors.dart';
import '../../../generated/assets.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(showBackButton: false, title: "User Profile"),
      body: SingleChildScrollView(
        child: Padding(
          padding: AppSizes.DEFAULT,
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                decoration: ShapeDecoration(
                  color: kQuaternaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Row(
                  children: [
                    CommonImageView(
                      imagePath: Assets.imagesUserProfile,
                      height: 50,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MyText(
                            text: "Kevin Backer",
                            size: 16,
                            weight: FontWeight.w700,
                            color: kBlackColor,
                          ),
                          SizedBox(height: 6),
                          MyText(
                            text: "kevinbacker234@gmail.com",
                            size: 14,
                            weight: FontWeight.w500,
                            color:Colors.black.withValues(alpha: 0.60),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: (){
                        Get.to(()=>EditProfileScreen());
                      },
                        child: Icon(Icons.arrow_forward_ios_rounded, size: 18)),
                  ],
                ),
              ),
              SizedBox(height: 15),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: ShapeDecoration(
                  gradient: LinearGradient(
                    begin: Alignment(0.00, 0.50),
                    end: Alignment(1.00, 0.50),
                    colors: [const Color(0xFFFC9512), const Color(0xFFFF914D)],
                  ),
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      width: 1,
                      color: Colors.white.withValues(alpha: 0.08),
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Row(
                  children: [
                    CommonImageView(
                      imagePath: Assets.imagesP1,
                      height: 45,
                    ),
                    SizedBox(width: 8,),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MyText(
                            text: "Premium Member",
                            size: 15,
                            weight: FontWeight.w700,
                            color: kQuaternaryColor,
                          ),
                          SizedBox(height: 3,),
                          MyText(
                            text: "Member since August 2024",
                            size: 14,
                            weight: FontWeight.w700,
                            color: Colors.white.withValues(alpha: 0.90),

                                    ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: (){
                        Get.to(()=>ProfileSubscriptionScreen());
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
                        decoration: ShapeDecoration(
                          color: kQuaternaryColor,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: MyText(
                          text: "Manage",
                          size: 14,
                          weight: FontWeight.w600,
                          color: kBlackColor,

                        ),
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 15),
              Align(
                alignment: Alignment.topLeft,
                child: MyText(
                  text: "GENERAL",
                  size: 12,
                  weight: FontWeight.w600,
                  color: Colors.black.withValues(alpha: 0.60),
                ),
              ),
              SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                decoration: ShapeDecoration(
                  color: kQuaternaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Column(
                  children: [
                    userRow(
                      name: "Account settings",
                      svgPath: Assets.svgAs,
                      onTap: () {
                        Get.to(()=>AccountSettingScreen());
                      },
                    ),
                    Divider(thickness: 0.5),
                    userRow(
                      name: "Change Password",
                      svgPath: Assets.svgCp,
                      onTap: () {
                        Get.to(()=>ChangePasswordScreen());
                      },
                    ),
                    Divider(thickness: 0.5),
                    userRow(
                      name: "Spins History",
                      svgPath: Assets.svgSh,
                      onTap: () {
                        Get.to(()=>SpinHistoryScreen());
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15),
              Align(
                alignment: Alignment.topLeft,
                child: MyText(
                  text: "SUPPORT",
                  size: 12,
                  weight: FontWeight.w600,
                  color: Colors.black.withValues(alpha: 0.60),
                ),
              ),
              SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                decoration: ShapeDecoration(
                  color: kQuaternaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Column(
                  children: [
                    userRow(
                      name: "Help & Support",
                      svgPath: Assets.svgHs,
                      onTap: () {
                        Get.to(()=>HelpAndSupportScreen());
                      },
                    ),
                    Divider(thickness: 0.5),
                    userRow(
                      name: "Terms & Conditions",
                      svgPath: Assets.svgTc,
                      onTap: () {
                        Get.to(()=>TermConditionScreen());
                      },
                    ),
                    Divider(thickness: 0.5),
                    userRow(
                      name: "Privacy Policy",
                      svgPath: Assets.svgSh,
                      onTap: () {
                        Get.to(()=>PrivacyPolicyScreen());
                      },
                    ),
                    Divider(thickness: 0.5),
                    userRow(
                      name: "Logout",
                      svgPath: Assets.svgLo,
                      show: false,
                      onTap: () {
                        ProfileBottomSheet.logoutAccount(context);
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget userRow({
    required String name,
    required String svgPath,
    VoidCallback? onTap,
    bool show = true,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            CommonImageView(svgPath: svgPath),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyText(
                    text: name,
                    size: 16,
                    weight: FontWeight.w700,
                    color: kBlackColor,
                  ),
                ],
              ),
            ),
            if(show)
            const Icon(Icons.arrow_forward_ios_rounded, size: 18),
          ],
        ),
      ),
    );
  }
}
