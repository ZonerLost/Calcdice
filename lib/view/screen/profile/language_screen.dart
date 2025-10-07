import 'package:caldice/view/custom/custom_appbar.dart';
import 'package:caldice/view/custom/my_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../config/constants/app_colors.dart';
import '../../../config/constants/app_sizes.dart';
import '../../../generated/assets.dart';
import '../../custom/common_image_view_widget.dart';
import '../../custom/my_text_widget.dart';


class LanguageScreen extends StatelessWidget {
   LanguageScreen({super.key});
  final languages = [
    {"title": "English", "icon": Assets.svgEnglish},
    {"title": "German", "icon": Assets.svgGermen},
    {"title": "Chinese", "icon": Assets.svgChinese},
    {"title": "Dutch", "icon": Assets.svgDutch},
    {"title": "French", "icon": Assets.svgFrench},
    {"title": "Arabic", "icon": Assets.svgArabic},
    // Last item (transparent)
  ];

  final selectedIndex = 0.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Language",
      ),
      body: Padding(
        padding: AppSizes.DEFAULT,
        child: Column(
          children: [
            ListView.builder(
              itemCount: languages.length,
              shrinkWrap: true,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                return Obx(() {
                  final isSelected = selectedIndex.value == index;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: GestureDetector(
                      onTap: () {
                        selectedIndex.value = index;
                      },
                      child: Container(
                        padding: AppSizes.DEFAULT,
                        decoration: ShapeDecoration(
                          color:  kQuaternaryColor,
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 1, color: isSelected ? kPrimaryColor : Colors.transparent),
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Row(
                          children: [
                            CommonImageView(svgPath: languages[index]["icon"]!),
                            const SizedBox(width: 8),
                            MyText(
                              text: languages[index]["title"]!,
                              size: 16,
                              weight: FontWeight.w600,
                              color: isSelected ? kPrimaryColor : Colors.black,
                            ),
                            const Spacer(),
                            if(isSelected)
                              Container(
                                width: 16,
                                height: 16,
                                decoration: ShapeDecoration(
                                  shape: const OvalBorder(
                                    side: BorderSide(width: 3, color: kPrimaryColor),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                },);
              },
            ),
            Spacer(),
            MyButton(onTap: (){}, buttonText: "Update")

          ],
        ),
      ),
    );
  }
}
