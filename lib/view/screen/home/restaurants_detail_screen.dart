import 'package:caldice/view/screen/home/recipe_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../config/constants/app_colors.dart';
import '../../../config/constants/app_fonts.dart';
import '../../../config/constants/app_sizes.dart';
import '../../../generated/assets.dart';
import '../../custom/common_image_view_widget.dart';
import '../../custom/my_text_widget.dart';



class RestaurantsDetailScreen extends StatelessWidget {
  const RestaurantsDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                CommonImageView(imagePath: Assets.imagesR1),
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
                      text: "Le Petit Jardin",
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
                    SizedBox(height: 10),
                    MyText(
                      text: "Restaurant Timings",
                      size: 18,
                      weight: FontWeight.w600,
                      color: Colors.black,
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MyText(
                          text: "Monday – Friday",
                          size: 16,
                          weight: FontWeight.w600,
                          color: Colors.black.withValues(alpha: 0.70),
                        ),
                        MyText(
                          text: "9:00 AM – 10:00 PM",
                          size: 16,
                          weight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MyText(
                          text: "Monday – Friday",
                          size: 16,
                          weight: FontWeight.w600,
                          color: Colors.black.withValues(alpha: 0.70),
                        ),
                        MyText(
                          text: "9:00 AM – 10:00 PM",
                          size: 16,
                          weight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Divider(thickness: 0.5),
                    SizedBox(height: 10),
                    GridView.builder(
                      itemCount: 4,
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2, // 2 columns
                        crossAxisSpacing: 6, // horizontal spacing between columns
                        mainAxisSpacing: 6,  // vertical spacing between rows
                        childAspectRatio: 0.7, // adjust height ratio (experiment as needed)
                      ),
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            Get.to(() =>  RecipeDetailScreen());
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Stack(
                                children: [
                                  CommonImageView(
                                    imagePath: Assets.imagesRr1,
                                    height: 175,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              MyText(
                                text: "French Onion Soup",
                                size: 14,
                                weight: FontWeight.w600,
                                color: kBlackColor,
                              ),
                              const SizedBox(height: 3),
                              MyText(
                                text: "\$45.00",
                                size: 12,
                                weight: FontWeight.w600,
                                color: Colors.black.withValues(alpha: 0.60),
                              ),
                            ],
                          ),
                        );
                      },
                    ),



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
