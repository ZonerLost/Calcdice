import 'package:caldice/config/constants/app_sizes.dart';
import 'package:caldice/view/custom/common_image_view_widget.dart';
import 'package:caldice/view/custom/custom_appbar.dart';
import 'package:caldice/view/custom/my_button.dart';
import 'package:caldice/view/custom/my_text_widget.dart';
import 'package:caldice/view/custom/my_textfeild.dart';
import 'package:caldice/view/screen/calories/food_scanner_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:simple_barcode_scanner/simple_barcode_scanner.dart';

import '../../../config/constants/app_colors.dart';
import '../../../generated/assets.dart';



class AddFoodManuallyCaloriesScreen extends StatelessWidget {
   AddFoodManuallyCaloriesScreen({super.key});
   final RxString scanResult = ''.obs;
   @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: CustomAppBar(
          title: "Add Food Manually",
        ),
        bottomNavigationBar: Padding(
          padding: AppSizes.DEFAULT,
          child: MyButton(
            onTap: () async {
              String? res = await SimpleBarcodeScanner.scanBarcode(
                context,
                barcodeAppBar: const BarcodeAppBar(
                  appBarTitle: 'Scan Ticket',
                  centerTitle: true,
                  enableBackButton: true,
                  backButtonIcon: Icon(Icons.arrow_back),
                ),
                isShowFlashIcon: true,
                delayMillis: 2000,
                cameraFace: CameraFace.back,
              );

              // Update reactive variable instead of using setState
              if (res != null && res != '-1') {
                scanResult.value = res;
              }
            },
            buttonText: "Scan Food",
          ),
        ),

        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              color: kQuaternaryColor,
              child: Column(
                children: [
                  Padding(
                    padding: AppSizes.HORIZONTAL,
                    child: MyTextField(
                      hint: "Enter food name",
                      filledColor: kBackGroundColor,
                      radius: 50,
                      marginBottom: 8,
                    ),
                  ),
                  Padding(
                    padding: AppSizes.HORIZONTAL,
                    child: MyTextField(
                      hint: "Calories",
                      filledColor: kBackGroundColor,
                      radius: 50,
                      marginBottom: 8,
                    ),
                  ),
                  Padding(
                    padding: AppSizes.HORIZONTAL,
                    child: MyBorderButton(
                      buttonText: "Add Food",
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(height: 15),
                  Padding(
                    padding: AppSizes.HORIZONTAL,
                    child: TabBar(
                      isScrollable: true,
                      tabAlignment: TabAlignment.start,
                      dividerColor: Colors.transparent,
                      indicatorColor: kPrimaryColor,
                      indicatorSize: TabBarIndicatorSize.tab,
                      labelColor: kPrimaryColor,
                      unselectedLabelColor: kTextColor,
                      labelStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      unselectedLabelStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                      indicatorPadding: const EdgeInsets.only(top: 5),
                      tabs: const [
                        Tab(text: "Recent"),
                        Tab(text: "Favourites"),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [

                  ListView.builder(
                    padding: AppSizes.DEFAULT,
                    physics: const BouncingScrollPhysics(),
                    itemCount: 4,
                    itemBuilder: (context, index) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        decoration: ShapeDecoration(
                          color: kQuaternaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  MyText(
                                    text: "Soft Cervelat",
                                    size: 16,
                                    weight: FontWeight.w600,
                                    color: kBlackColor,
                                  ),
                                  const SizedBox(height: 4),
                                  MyText(
                                    text: "100 g | 362 kcal",
                                    size: 14,
                                    weight: FontWeight.w500,
                                    color: kTextColor,
                                  ),
                                ],
                              ),
                            ),
                            CommonImageView(
                              imagePath: index % 2 == 0 ? Assets.imagesAddMore : Assets.imagesTick,
                              height: 35,
                            )

                          ],
                        ),
                      );
                    },
                  ),
                  ListView.builder(
                    padding: AppSizes.DEFAULT,
                    physics: const BouncingScrollPhysics(),
                    itemCount: 3,
                    itemBuilder: (context, index) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        decoration: ShapeDecoration(
                          color: kQuaternaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  MyText(
                                    text: "Soft Cervelat",
                                    size: 16,
                                    weight: FontWeight.w600,
                                    color: kBlackColor,
                                  ),
                                  const SizedBox(height: 4),
                                  MyText(
                                    text: "100 g | 362 kcal",
                                    size: 14,
                                    weight: FontWeight.w500,
                                    color: kTextColor,
                                  ),
                                ],
                              ),
                            ),
                            CommonImageView(
                              imagePath: index % 2 == 0 ? Assets.imagesAddMore : Assets.imagesTick,
                              height: 35,
                            )

                          ],
                        ),
                      );
                    },
                  ),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

