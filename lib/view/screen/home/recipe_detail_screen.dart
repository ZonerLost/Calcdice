import 'package:caldice/config/constants/app_fonts.dart';
import 'package:caldice/view/custom/common_image_view_widget.dart';
import 'package:caldice/view/custom/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../config/constants/app_colors.dart';
import '../../../generated/assets.dart';

class RecipeDetailScreen extends StatelessWidget {
  RecipeDetailScreen({super.key});
  final RxBool isExpanded = false.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Container(
        width: 265,
        height: 52,
        decoration: ShapeDecoration(
          color: kPrimaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100),
          ),
          shadows: [
            BoxShadow(
              color: Color(0x26000000),
              blurRadius: 30,
              offset: Offset(0, 1),
              spreadRadius: 0,
            )
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CommonImageView(svgPath: Assets.svgWatchVideo,),
            SizedBox(width: 8,),
            MyText(
              text: "Watch Video",
              size: 16,
              weight: FontWeight.w600,
              color: kQuaternaryColor,
            )
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                CommonImageView(imagePath: Assets.imagesRecipe1),
                Positioned(
                  top: 40,
                    left: 15,
                    right: 15,
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: (){
                            Get.back();
                          },
                          child: CommonImageView(
                            imagePath: Assets.imagesBackArrow,
                            height: 45,
                          ),
                        ),
                        Spacer(),
                        CommonImageView(
                          imagePath: Assets.imagesShare,
                          height: 45,
                        ),
                        SizedBox(width: 8,),
                        CommonImageView(
                          imagePath: Assets.imagesLikes,
                          height: 45,
                        ),
                      ],
                    ),
                ),
                Positioned(
                  bottom: 0,
                  right: 25,
                  left: 25,
                  child: Container(
                    height: 10,
                    decoration: ShapeDecoration(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Container(
              width: double.infinity,
              decoration: ShapeDecoration(
                color: kBackGroundColor,
                shape: RoundedRectangleBorder(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(
                      text: "Grilled Lemon Herb Chicken",
                      size: 24,
                      weight: FontWeight.w600,
                      color: kBlackColor,
                    ),
                    SizedBox(height: 8),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text:
                                'A juicy, flavorful chicken dish marinated with fresh lemon, garlic, and herbs, then grilled to perfection. This light and protein-packed recipe is perfect for a quick weeknight dinner or a healthy... ',
                            style: TextStyle(
                              color: Colors.black.withValues(alpha: 0.70),
                              fontSize: 14,
                              fontFamily: AppFonts.satoshi,
                              fontWeight: FontWeight.w500,
                              height: 1.29,
                            ),
                          ),
                          TextSpan(
                            text: 'Read more',
                            style: TextStyle(
                              color: kPrimaryColor,
                              fontSize: 14,
                              fontFamily: AppFonts.satoshi,
                              fontWeight: FontWeight.w700,
                              height: 1.29,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 66,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: ShapeDecoration(
                              color: kQuaternaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CommonImageView(
                                  imagePath: Assets.imagesClock1,
                                  height: 25,
                                ),
                                SizedBox(height: 10),
                                MyText(
                                  text: "20 mins",
                                  size: 14,
                                  weight: FontWeight.w600,
                                  color: kBlackColor,
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: Container(
                            height: 66,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: ShapeDecoration(
                              color: kQuaternaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CommonImageView(
                                  imagePath: Assets.imagesKcal,
                                  height: 25,
                                ),
                                SizedBox(height: 10),
                                MyText(
                                  text: "156 kcal",
                                  size: 14,
                                  weight: FontWeight.w600,
                                  color: kBlackColor,
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: Container(
                            height: 66,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: ShapeDecoration(
                              color: kQuaternaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CommonImageView(
                                  imagePath: Assets.imagesFats,
                                  height: 25,
                                ),
                                SizedBox(height: 10),
                                MyText(
                                  text: "100g fats",
                                  size: 14,
                                  weight: FontWeight.w600,
                                  color: kBlackColor,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Divider(thickness: 0.5),
                    ExpandableIngredients(),
                    Divider(),
                    ExpandableRestaurants(),
                    Divider(),
                    ExpandableInstructions(),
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

class ExpandableIngredients extends StatelessWidget {
  final RxBool isExpanded = false.obs;

  ExpandableIngredients({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              isExpanded.value = !isExpanded.value; // toggle expand/collapse
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyText(
                  text: "Ingredients",
                  size: 18,
                  weight: FontWeight.w600,
                  color: kBlackColor,
                ),
                Obx(
                  () => Icon(
                    isExpanded.value
                        ? Icons
                              .remove // show minus if expanded
                        : Icons.add, // show plus if collapsed
                    color: kBlackColor,
                  ),
                ),
              ],
            ),
          ),

          // Expandable List
          Obx(
            () => AnimatedCrossFade(
              duration: const Duration(milliseconds: 300),
              crossFadeState: isExpanded.value
                  ? CrossFadeState.showFirst
                  : CrossFadeState.showSecond,
              firstChild: ListView.builder(
                itemCount: 6,
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(vertical: 10),
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: MyText(
                            text: "${index +1}.  Olive oil",
                            size: 16,
                            weight: FontWeight.w600,
                            color: kTextColor,
                          ),
                        ),
                        MyText(
                          text: "100g",
                          size: 14,
                          weight: FontWeight.w600,
                          color: kTextColor,
                        ),
                      ],
                    ),
                  );
                },
              ),
              secondChild: const SizedBox.shrink(), // hidden state
            ),
          ),
        ],
      ),
    );
  }
}


class ExpandableRestaurants extends StatelessWidget {
  final RxBool isExpanded = false.obs;

  ExpandableRestaurants({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              isExpanded.value = !isExpanded.value; // toggle expand/collapse
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyText(
                  text: "Restaurants I can find",
                  size: 18,
                  weight: FontWeight.w600,
                  color: kBlackColor,
                ),
                Obx(
                  () => Icon(
                    isExpanded.value
                        ? Icons
                              .remove // show minus if expanded
                        : Icons.add, // show plus if collapsed
                    color: kBlackColor,
                  ),
                ),
              ],
            ),
          ),

          // Expandable List
          Obx(
            () => AnimatedCrossFade(
              duration: const Duration(milliseconds: 300),
              crossFadeState: isExpanded.value
                  ? CrossFadeState.showFirst
                  : CrossFadeState.showSecond,
              firstChild: ListView.builder(
                itemCount: 3,
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(vertical: 10),
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Row(
                      children: [
                        CommonImageView(
                          imagePath: Assets.imagesLeg,
                          height: 50,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MyText(
                                text: "Grilled Chicken Breast",
                                size: 16,
                                weight: FontWeight.w600,
                                color: kBlackColor,
                              ),
                              const SizedBox(height: 5),
                              MyText(
                                text: "Spin Time : 12:22 AM",
                                size: 12,
                                weight: FontWeight.w600,
                                color: kTextColor,
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: ShapeDecoration(
                            color: kQuaternaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(100),
                            ),
                          ),
                          child: MyText(
                            text: "Google Map",
                            size: 12,
                            weight: FontWeight.w600,
                            color: kBlackColor,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              secondChild: const SizedBox.shrink(), // hidden state
            ),
          ),
        ],
      ),
    );
  }
}


class ExpandableInstructions extends StatelessWidget {
  final RxBool isExpanded = false.obs;

  ExpandableInstructions({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Column(
        children: [
          /// Header Row (Title + Expand/Collapse Icon)
          GestureDetector(
            onTap: () {
              isExpanded.value = !isExpanded.value;
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyText(
                  text: "Instructions",
                  size: 18,
                  weight: FontWeight.w600,
                  color: kBlackColor,
                ),
                Obx(() => Icon(
                  isExpanded.value ? Icons.remove : Icons.add,
                  color: kBlackColor,
                )),
              ],
            ),
          ),

          const SizedBox(height: 8),

          /// Expandable Content
          Obx(() => AnimatedCrossFade(
            duration: const Duration(milliseconds: 300),
            crossFadeState: isExpanded.value
                ? CrossFadeState.showFirst
                : CrossFadeState.showSecond,
            firstChild: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(
                      text: "1.",
                      size: 14,
                      color: Colors.black.withValues(alpha: 0.70),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: MyText(
                        text:
                        "In a bowl, mix olive oil, lemon juice & zest, garlic, oregano, thyme, salt, and pepper.",
                        size: 14,
                        color: Colors.black.withValues(alpha: 0.70),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(
                      text: "2.",
                      size: 14,
                      color: Colors.black.withValues(alpha: 0.70),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: MyText(
                        text:
                        "Add chicken breasts, coat evenly, and marinate for 15 minutes.",
                        size: 14,
                        color: Colors.black.withValues(alpha: 0.70),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(
                      text: "3.",
                      size: 14,
                      color: Colors.black.withValues(alpha: 0.70),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: MyText(
                        text:
                        "Preheat grill (or skillet) to medium-high heat. Cook chicken 6–7 minutes per side until golden and fully cooked (internal temp 165°F / 74°C). Remove, let rest 5 minutes, and slice. Garnish with fresh parsley and serve warm.",
                        size: 14,
                        color: Colors.black.withValues(alpha: 0.70),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            secondChild: const SizedBox.shrink(),
          )),
        ],
      ),
    );
  }
}

