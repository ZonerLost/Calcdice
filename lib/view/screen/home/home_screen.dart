import 'package:caldice/config/constants/app_sizes.dart';
import 'package:caldice/generated/assets.dart';
import 'package:caldice/view/custom/common_image_view_widget.dart';
import 'package:caldice/view/custom/my_text_widget.dart';
import 'package:caldice/view/custom/my_textfeild.dart';
import 'package:caldice/view/screen/home/game_dice_screen.dart';
import 'package:caldice/view/screen/home/recipe_detail_screen.dart';
import 'package:caldice/view/screen/home/roll_dice_screen.dart';
import 'package:caldice/view/screen/home/search_screen.dart';
import 'package:caldice/view/screen/notification/notification_screen.dart';
import 'package:caldice/view/screen/subscriptions/subscription_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../../../config/constants/app_colors.dart';
import '../../../config/constants/app_fonts.dart';
import 'home_bottom_sheet.dart';



class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyText(
              text: "Welcome Back!",
              size: 12,
              weight: FontWeight.w500,
              color: Colors.black.withValues(alpha: 0.60),
            ),
            MyText(
              text: "Christopher Henry",
              size: 16,
              weight: FontWeight.w600,
              color: Colors.black,
            ),
          ],
        ),
        actions: [
          Row(
            children: [
              GestureDetector(
                onTap: (){
                  Get.to(()=>NotificationScreen());
                },
                  child: CommonImageView(imagePath: Assets.imagesHomeNotification,height: 40,)),
              SizedBox(width: 10,),
              GestureDetector(
                onTap: (){
                  Get.to(()=>SubscriptionScreen());
                },
                  child: CommonImageView(imagePath: Assets.imagesH1,height: 40,)),
              SizedBox(width: 20,),
            ],
          )
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60), // set height
          child: Padding(
            padding: AppSizes.DEFAULT,
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: (){
                      //Get.to(()=>SearchScreen());
                    },
                    child: MyTextField(
                      onTap:(){
                        Get.to(()=>SearchScreen());
                      } ,
                      radius: 50,
                      marginBottom: 0,
                      filledColor:  const Color(0xFFF9F9F9),
                      hint: "Search here...",
                      prefix: Padding(
                        padding: const EdgeInsets.all(10),
                        child: CommonImageView(
                          svgPath: Assets.svgSearch,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 8,),
                GestureDetector(
                  onTap: (){
                    HomeBottomSheet.filterBottomSheet(context);
                  },
                  child: CommonImageView(
                    imagePath: Assets.imagesFilter,
                    height: 40,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          children: [
            SizedBox(height: 15,),
            Padding(
              padding: AppSizes.HORIZONTAL,
              child: Container(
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
            ),
            Padding(
            padding: AppSizes.DEFAULT,
            child: Stack(
              children: [
                CommonImageView(
                  imagePath: Assets.imagesHf1,
                ),
                Padding(
                  padding: AppSizes.DEFAULT,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyText(
                        text: "Roll and Eat",
                        size: 20,
                        weight: FontWeight.w600,
                        color: kQuaternaryColor,
                      ),
                      SizedBox(height: 7,),
                      MyText(
                        text: "Spin the dice and find \nthe best food.",
                        size: 14,
                        weight: FontWeight.w600,
                        color: kQuaternaryColor,
                      ),
                      SizedBox(height: 10,),
                      GestureDetector(
                        onTap: (){
                          Get.to(()=>RollDiceScreen());
                        },
                        child: Container(
                          width: 102,
                          height: 32,
                          decoration: ShapeDecoration(
                            color: kQuaternaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(100),
                            ),
                          ),
                          child: Center(
                            child: MyText(
                              text: "Roll Dice",
                              size: 14,
                              weight: FontWeight.w600,
                              color: kPrimaryColor,
                            ),
                          ),
                        ),
                      )



                    ],
                  ),
                ),

              ],
            ),
          ),
            Padding(
              padding: AppSizes.HORIZONTAL,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MyText(
                    text: "Recommended Recipes",
                    size: 16,
                    weight: FontWeight.w600,
                    color: kBlackColor,
                  ),
                  MyText(
                    text: "See all",
                    size: 14,
                    weight: FontWeight.w600,
                    color: kPrimaryColor,
                  ),
                ],
              ),
            ),
            SizedBox(height: 10,),
            SizedBox(
              height: 230,
              child: ListView.builder(
                itemCount: 10,
                shrinkWrap: true,
                padding: AppSizes.HORIZONTAL,
                physics: BouncingScrollPhysics(),
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: GestureDetector(
                    onTap: (){
                      Get.to(()=>RecipeDetailScreen());
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          children: [
                            CommonImageView(imagePath: Assets.imagesRr1,height: 175,),
                            Container(
                              margin: EdgeInsets.all(10),
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                              decoration: ShapeDecoration(
                                color: kQuaternaryColor,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  CommonImageView(svgPath: Assets.svgRrw,),
                                  SizedBox(width: 5,),
                                  MyText(
                                    text: "10 mins",
                                    size: 12,
                                    weight: FontWeight.w600,
                                    color: kBlackColor,
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                        SizedBox(height: 6,),
                        MyText(
                          text: "Spicy Thai Tom Yum",
                          size: 14,
                          weight: FontWeight.w600,
                          color: kBlackColor,
                        ),
                        SizedBox(height: 3,),
                        MyText(
                          text: "A tangy and spicy thai soup...",
                          size: 12,
                          weight: FontWeight.w600,
                          color: Colors.black.withValues(alpha: 0.60),
                        ),
                      ],
                    ),
                  ),
                );
              },),
            ),
            Padding(
              padding: AppSizes.DEFAULT,
              child: Stack(
                children: [
                  CommonImageView(
                    imagePath: Assets.imagesStartGame,
                  ),
                  Padding(
                    padding: AppSizes.DEFAULT,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MyText(
                          text: "Who’s Pay",
                          size: 20,
                          weight: FontWeight.w600,
                          color: kBlackColor,
                        ),
                        SizedBox(height: 7,),
                        MyText(
                          text: "Roll the dice to decide\nwho picks up the bill!",
                          size: 14,
                          weight: FontWeight.w600,
                          color: kBlackColor,
                        ),
                        SizedBox(height: 10,),
                        GestureDetector(
                          onTap: (){
                            Get.to(()=>GameDiceScreen());
                          },
                          child: Container(
                            width: 102,
                            height: 32,
                            decoration: ShapeDecoration(
                              color: kQuaternaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(100),
                              ),
                            ),
                            child: Center(
                              child: MyText(
                                text: "Start Game",
                                size: 14,
                                weight: FontWeight.w600,
                                color: kBlackColor,
                              ),
                            ),
                          ),
                        )



                      ],
                    ),
                  ),

                ],
              ),
            ),
            Padding(
              padding: AppSizes.HORIZONTAL,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MyText(
                    text: "Popular Restaurants",
                    size: 16,
                    weight: FontWeight.w600,
                    color: kBlackColor,
                  ),
                  MyText(
                    text: "See all",
                    size: 14,
                    weight: FontWeight.w600,
                    color: kPrimaryColor,
                  ),
                ],
              ),
            ),
            SizedBox(height: 10,),
            SizedBox(
              height: 230,
              child: ListView.builder(
                itemCount: 10,
                shrinkWrap: true,
                padding: AppSizes.HORIZONTAL,
                physics: BouncingScrollPhysics(),
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: GestureDetector(
                      onTap: (){
                        Get.to(()=>RecipeDetailScreen());
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            children: [
                              CommonImageView(imagePath: Assets.imagesRr1,height: 175,),
                              Container(
                                margin: EdgeInsets.all(10),
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                                decoration: ShapeDecoration(
                                  color: kQuaternaryColor,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    CommonImageView(svgPath: Assets.svgRrw,),
                                    SizedBox(width: 5,),
                                    MyText(
                                      text: "10 mins",
                                      size: 12,
                                      weight: FontWeight.w600,
                                      color: kBlackColor,
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                          SizedBox(height: 6,),
                          MyText(
                            text: "Spicy Thai Tom Yum",
                            size: 14,
                            weight: FontWeight.w600,
                            color: kBlackColor,
                          ),
                          SizedBox(height: 3,),
                          MyText(
                            text: "A tangy and spicy thai soup...",
                            size: 12,
                            weight: FontWeight.w600,
                            color: Colors.black.withValues(alpha: 0.60),
                          ),
                        ],
                      ),
                    ),
                  );
                },),
            ),
            Padding(
              padding: AppSizes.DEFAULT,
              child: Container(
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
                            text: "Become a pro member",
                            size: 15,
                            weight: FontWeight.w700,
                            color: kQuaternaryColor,
                          ),
                          SizedBox(height: 3,),
                          MyText(
                            text: "Check out our amazing deals",
                            size: 14,
                            weight: FontWeight.w700,
                            color: Colors.white.withValues(alpha: 0.90),

                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
                      decoration: ShapeDecoration(
                        color: kQuaternaryColor,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: MyText(
                        text: "Upgrade",
                        size: 14,
                        weight: FontWeight.w600,
                        color: kBlackColor,

                      ),
                    )
                  ],
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
