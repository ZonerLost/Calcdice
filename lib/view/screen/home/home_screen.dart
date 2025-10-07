import 'package:caldice/config/constants/app_sizes.dart';
import 'package:caldice/generated/assets.dart';
import 'package:caldice/view/custom/common_image_view_widget.dart';
import 'package:caldice/view/custom/my_text_widget.dart';
import 'package:caldice/view/custom/my_textfeild.dart';
import 'package:caldice/view/screen/home/game_dice_screen.dart';
import 'package:caldice/view/screen/home/recipe_detail_screen.dart';
import 'package:caldice/view/screen/home/roll_dice_screen.dart';
import 'package:caldice/view/screen/notification/notification_screen.dart';
import 'package:caldice/view/screen/subscriptions/subscription_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../config/constants/app_colors.dart';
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
                  child: MyTextField(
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
              height: 215,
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
              height: 215,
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
