import 'package:caldice/config/constants/app_sizes.dart';
import 'package:caldice/view/custom/common_image_view_widget.dart';
import 'package:caldice/view/custom/custom_appbar.dart';
import 'package:caldice/view/custom/my_button.dart';
import 'package:caldice/view/custom/my_text_widget.dart';
import 'package:caldice/view/screen/profile/profile_bottomSheet.dart';
import 'package:flutter/material.dart';

import '../../../config/constants/app_colors.dart';
import '../../../generated/assets.dart';



class ProfileSubscriptionScreen extends StatelessWidget {
  const ProfileSubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Subscription",
      ),
      body: Padding(
        padding: AppSizes.DEFAULT,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyText(
              text: "CURRENT PLAN",
              size: 12,
              weight: FontWeight.w600,
              color: Colors.black.withValues(alpha: 0.60),
            ),
            SizedBox(height: 10,),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
              decoration: ShapeDecoration(
                color:kQuaternaryColor,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      CommonImageView(
                        imagePath: Assets.imagesFreetrail,
                        height: 45,
                      ),
                    SizedBox(width: 8,),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MyText(
                            text: "Free trial",
                            size: 16,
                            weight: FontWeight.w600,
                            color: kBlackColor,
                          ),
                          SizedBox(height: 5,),
                          MyText(
                            text: "Your free trial will expire in 2 days.",
                            size: 14,
                            weight: FontWeight.w500,
                            color: kTextColor,
                          ),
                        ],
                      ),
                    ),
                      Container(
                        width: 66,
                        height: 28,
                        decoration: ShapeDecoration(
                          color: const Color(0x1929A969),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ),
                        child: Center(
                          child: MyText(
                            text: "Active",
                            size: 14,
                            weight: FontWeight.w600,
                            color: const Color(0xFF29A969),
                          ),
                        ),
                      )

                    ],
                  ),
                  SizedBox(height: 8,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MyText(
                        text: "Subscribed : May 23, 2025",
                        size: 13,
                        weight: FontWeight.w600,
                        color: kTextColor,
                      ),
                      MyText(
                        text: "1 / 3 days used",
                        size: 13,
                        weight: FontWeight.w600,
                        color: kTextColor,
                      ),
                    ],
                  ),
                  SizedBox(height: 20,),
                  LinearProgressIndicator(
                    value: 0.6, // between 0.0 and 1.0
                    backgroundColor: Colors.grey.shade200,
                    color: kPrimaryColor,
                    minHeight: 6,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  SizedBox(height: 20,),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 36,
                          decoration: ShapeDecoration(
                            color: const Color(0x99F4F4F4),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(100),
                            ),
                          ),
                          child: Center(
                            child: MyText(
                              text: "Cancel",
                              size: 14,
                              weight: FontWeight.w600,
                              color: kTextColor,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10,),
                      Expanded(
                        child: Container(
                          height: 36,
                          decoration: ShapeDecoration(
                            color: kPrimaryLightColor,
                            shape: RoundedRectangleBorder(
                              side: BorderSide(
                                width: 1,
                                color: kPrimaryColor,
                              ),
                              borderRadius: BorderRadius.circular(100),
                            ),
                          ),
                          child: Center(
                            child: MyText(
                              text: "Auto Renewal On",
                              size: 14,
                              weight: FontWeight.w600,
                              color: kPrimaryColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
            SizedBox(height: 20,),
            MyText(
              text: "PAYMENT METHODS",
              size: 12,
              weight: FontWeight.w600,
              color: Colors.black.withValues(alpha: 0.60),
            ),
            SizedBox(height: 10,),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
              decoration: ShapeDecoration(
                color:kQuaternaryColor,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MyText(
                              text: "Mastercard ***56",
                              size: 16,
                              weight: FontWeight.w600,
                              color: kBlackColor,
                            ),
                            SizedBox(height: 5,),
                            MyText(
                              text: "Expiry date: 05/29",
                              size: 14,
                              weight: FontWeight.w500,
                              color: kTextColor,
                            ),
                          ],
                        ),
                      ),
                      CommonImageView(
                        imagePath: Assets.imagesDelete,
                        height: 30,
                      ),
                      SizedBox(width: 8,),
                      CommonImageView(
                        imagePath: Assets.imagesEdit,
                        height: 30,
                      ),

                    ],
                  ),
                ],
              ),
            ),
            Spacer(),
            MyButton(onTap: (){
              ProfileBottomSheet.cardInformation(context);
            }, buttonText: "Add new card"),


          ],
        ),
      ),
    );
  }
}
