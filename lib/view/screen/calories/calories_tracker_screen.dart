import 'package:caldice/config/constants/app_fonts.dart';
import 'package:caldice/config/constants/app_sizes.dart';
import 'package:caldice/view/custom/custom_appbar.dart';
import 'package:caldice/view/custom/my_text_widget.dart';
import 'package:caldice/view/screen/calories/add_food_manaually_calories_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../../../config/constants/app_colors.dart';
import '../../../generated/assets.dart';
import '../../custom/common_image_view_widget.dart';
import 'calories_chart.dart';

class CaloriesTrackerScreen extends StatelessWidget {
  const CaloriesTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(showBackButton: false, title: "Calories"),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Padding(
          padding: AppSizes.DEFAULT,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: ShapeDecoration(
                  color: kQuaternaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        SizedBox(
                          width: 170,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: CircularPercentIndicator(
                              radius: 70.0,
                              lineWidth: 13.0,
                              animation: true,
                              percent: 0.3,
                              circularStrokeCap: CircularStrokeCap.round,
                              progressColor: kPrimaryColor,
                              backgroundColor: Colors.grey.shade200,
                              center: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text.rich(
                                    TextSpan(
                                      children: [
                                        TextSpan(
                                          text: '325',
                                          style: TextStyle(
                                            color: kBlackColor,
                                            fontSize: 22,
                                            fontFamily: AppFonts.satoshi,
                                            fontWeight: FontWeight.w700,
                                            height: 0.91,
                                            letterSpacing: -0.22,
                                          ),
                                        ),
                                        TextSpan(
                                          text: ' ',
                                          style: TextStyle(
                                            color: kBlackColor,
                                            fontSize: 16,
                                            fontFamily: AppFonts.satoshi,
                                            fontWeight: FontWeight.w500,
                                            height: 1.25,
                                            letterSpacing: -0.16,
                                          ),
                                        ),
                                        TextSpan(
                                          text: 'cal',
                                          style: TextStyle(
                                            color: kTextColor,
                                            fontSize: 14,
                                            fontFamily: AppFonts.satoshi,
                                            fontWeight: FontWeight.w500,
                                            height: 1.43,
                                            letterSpacing: -0.14,
                                          ),
                                        ),
                                      ],
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  SizedBox(height: 3),
                                  MyText(
                                    text: "This Month",
                                    size: 14,
                                    weight: FontWeight.w600,
                                    color: kTextColor,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  height: 35,
                                  width: 2,
                                  color: kPrimaryColor,
                                ),
                                SizedBox(width: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    MyText(
                                      text: "Calories Eaten",
                                      size: 12,
                                      weight: FontWeight.w600,
                                      color: kTextColor,
                                    ),
                                    SizedBox(height: 4),
                                    Text.rich(
                                      TextSpan(
                                        children: [
                                          TextSpan(
                                            text: '1267 ',
                                            style: TextStyle(
                                              color: kBlackColor,
                                              fontSize: 16,
                                              fontFamily: AppFonts.satoshi,
                                              fontWeight: FontWeight.w600,
                                              height: 1.25,
                                              letterSpacing: -0.16,
                                            ),
                                          ),
                                          TextSpan(
                                            text: 'cal',
                                            style: TextStyle(
                                              color: kTextColor,
                                              fontSize: 14,
                                              fontFamily: AppFonts.satoshi,
                                              fontWeight: FontWeight.w500,
                                              height: 1.43,
                                              letterSpacing: -0.14,
                                            ),
                                          ),
                                        ],
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            SizedBox(height: 20),
                            Row(
                              children: [
                                Container(
                                  height: 35,
                                  width: 2,
                                  color: kPrimaryColor,
                                ),
                                SizedBox(width: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    MyText(
                                      text: "Calories Eaten",
                                      size: 12,
                                      weight: FontWeight.w600,
                                      color: kTextColor,
                                    ),
                                    SizedBox(height: 4),
                                    Text.rich(
                                      TextSpan(
                                        children: [
                                          TextSpan(
                                            text: '1267 ',
                                            style: TextStyle(
                                              color: kBlackColor,
                                              fontSize: 16,
                                              fontFamily: AppFonts.satoshi,
                                              fontWeight: FontWeight.w600,
                                              height: 1.25,
                                              letterSpacing: -0.16,
                                            ),
                                          ),
                                          TextSpan(
                                            text: 'cal',
                                            style: TextStyle(
                                              color: kTextColor,
                                              fontSize: 14,
                                              fontFamily: AppFonts.satoshi,
                                              fontWeight: FontWeight.w500,
                                              height: 1.43,
                                              letterSpacing: -0.14,
                                            ),
                                          ),
                                        ],
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              MyText(
                                text: "Carbs",
                                size: 12,
                                weight: FontWeight.w600,
                                color: kTextColor,
                              ),
                              SizedBox(height: 5),
                              SizedBox(
                                height: 5,
                                child: LinearProgressIndicator(
                                  value: 0.6, // between 0.0 and 1.0
                                  backgroundColor: Colors.grey.shade200,
                                  color: Color(0xFFEA4335),
                                  minHeight: 6,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              SizedBox(height: 5),
                              MyText(
                                text: "8/222g",
                                size: 12,
                                weight: FontWeight.w600,
                                color: kBlackColor,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            children: [
                              MyText(
                                text: "Proteins",
                                size: 12,
                                weight: FontWeight.w600,
                                color: kTextColor,
                              ),
                              SizedBox(height: 5),
                              SizedBox(
                                height: 5,
                                child: LinearProgressIndicator(
                                  value: 0.6, // between 0.0 and 1.0
                                  backgroundColor: Colors.grey.shade200,
                                  color: Color(0xFF4285F4),
                                  minHeight: 6,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              SizedBox(height: 5),
                              MyText(
                                text: "8/222g",
                                size: 12,
                                weight: FontWeight.w600,
                                color: kBlackColor,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            children: [
                              MyText(
                                text: "Fats",
                                size: 12,
                                weight: FontWeight.w600,
                                color: kTextColor,
                              ),
                              SizedBox(height: 5),
                              SizedBox(
                                height: 5,
                                child: LinearProgressIndicator(
                                  value: 0.6, // between 0.0 and 1.0
                                  backgroundColor: Colors.grey.shade200,
                                  color: kPrimaryColor,
                                  minHeight: 6,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              SizedBox(height: 5),
                              MyText(
                                text: "8/222g",
                                size: 12,
                                weight: FontWeight.w600,
                                color: kBlackColor,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                decoration: ShapeDecoration(
                  color: kQuaternaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MyText(
                          text: "Food Intake",
                          size: 16,
                          weight: FontWeight.w600,
                          color: kBlackColor,
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: ShapeDecoration(
                            color: const Color(0xFFFAFAFA),
                            shape: RoundedRectangleBorder(
                              side: BorderSide(
                                width: 1,
                                color: const Color(0x7FE3E3E3),
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Row(
                            children: [
                              MyText(
                                text: "This Week",
                                size: 14,
                                weight: FontWeight.w600,
                                color: kBlackColor,
                              ),
                              SizedBox(width: 5),
                              Icon(
                                Icons.keyboard_arrow_down_sharp,
                                color: kBlackColor,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    NutrientBarChart(),
                  ],
                ),
              ),
              SizedBox(height: 15),
              MyText(
                text: "Recommended Meals",
                size: 16,
                weight: FontWeight.w600,
                color: kBlackColor,
              ),
              SizedBox(height: 10),
              ListView.builder(
                itemCount: 10,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: GestureDetector(
                      onTap: (){
                        Get.to(()=>AddFoodManuallyCaloriesScreen());
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: ShapeDecoration(
                          color: kQuaternaryColor,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: Row(
                          children: [
                            CommonImageView(imagePath: Assets.imagesLeg,height: 50,),
                            SizedBox(width: 10,),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                MyText(
                                  text: "Boiled Chicken Breasts (500g)",
                                  size: 16,
                                  weight: FontWeight.w600,
                                  color: kBlackColor,
                                ),
                                SizedBox(height: 5,),
                                MyText(
                                  text: "50 kcal  |  100g Fats  |  100g protein",
                                  size: 12,
                                  weight: FontWeight.w600,
                                  color: kTextColor,
                                ),

                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  );

                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
