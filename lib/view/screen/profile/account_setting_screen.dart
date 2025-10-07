import 'package:caldice/config/constants/app_sizes.dart';
import 'package:caldice/view/custom/custom_appbar.dart';
import 'package:caldice/view/screen/profile/language_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../config/constants/app_colors.dart';
import '../../../generated/assets.dart';
import '../../custom/common_image_view_widget.dart';
import '../../custom/customswitch.dart';
import '../../custom/my_text_widget.dart';


class AccountSettingScreen extends StatelessWidget {
   AccountSettingScreen({super.key});

  var isDarkMode = false.obs;
  var isNotification = false.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Account Settings",
      ),
      body: Padding(
        padding: AppSizes.DEFAULT,
        child: Column(
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: MyText(
                text: "APP SETTINGS",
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
                 InkWell(
                   onTap: (){},
                   child: Padding(
                     padding: const EdgeInsets.symmetric(vertical: 4),
                     child: Row(
                       children: [
                         CommonImageView(svgPath: Assets.svgNotification),
                         const SizedBox(width: 8),
                         Expanded(
                           child: Column(
                             crossAxisAlignment: CrossAxisAlignment.start,
                             children: [
                               MyText(
                                 text: "Enable Notifications",
                                 size: 16,
                                 weight: FontWeight.w700,
                                 color: kBlackColor,
                               ),
                             ],
                           ),
                         ),
                         Obx(() => Switch(
                           padding: EdgeInsets.zero,
                           materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                           activeTrackColor: Colors.green,
                           value: isNotification.value,
                           onChanged: (val) {
                             isNotification.value = val;
                           },
                         )),
                       ],
                     ),
                   ),
                 ),
                 Divider(thickness: 0.5,),
                 InkWell(
                   onTap: (){},
                   child: Padding(
                     padding: const EdgeInsets.symmetric(vertical: 4),
                     child: Row(
                       children: [
                         CommonImageView(svgPath: Assets.svgDm),
                         const SizedBox(width: 8),
                         Expanded(
                           child: Column(
                             crossAxisAlignment: CrossAxisAlignment.start,
                             children: [
                               MyText(
                                 text: "Switch to Dark Mode",
                                 size: 16,
                                 weight: FontWeight.w700,
                                 color: kBlackColor,
                               ),
                             ],
                           ),
                         ),
                         Obx(() => Switch(
                           padding: EdgeInsets.zero,
                           materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                           activeTrackColor: Colors.green,
                           value: isDarkMode.value,
                           onChanged: (val) {
                             isDarkMode.value = val;
                           },
                         )),
                       ],
                     ),
                   ),
                 ),
                 Divider(thickness: 0.5,),
                 InkWell(
                   onTap: (){

                   },
                   child: Padding(
                     padding: const EdgeInsets.symmetric(vertical: 8),
                     child: Row(
                       children: [
                         CommonImageView(svgPath: Assets.svgHeart),
                         const SizedBox(width: 8),
                         Expanded(
                           child: Column(
                             crossAxisAlignment: CrossAxisAlignment.start,
                             children: [
                               MyText(
                                 text: "Favourites",
                                 size: 16,
                                 weight: FontWeight.w700,
                                 color: kBlackColor,
                               ),
                             ],
                           ),
                         ),
                           const Icon(Icons.arrow_forward_ios_rounded, size: 18),
                       ],
                     ),
                   ),
                 ),
               ],
              ),
            ),
            SizedBox(height: 25),
            Align(
              alignment: Alignment.topLeft,
              child: MyText(
                text: "USER PREFERENCES",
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
                    name: "Language",
                    text2: "English",
                    onTap: () {
                      Get.to(()=>LanguageScreen());
                    },
                  ),
                  Divider(thickness: 0.5),
                  userRow(
                    name: "Diet",
                    text2: "Vegan",
                    onTap: () {},
                  ),
                  Divider(thickness: 0.5),
                  userRow(
                    name: "How often you cook?",
                    text2: "Regular",
                    onTap: () {},
                  ),
                  Divider(thickness: 0.5),
                  userRow(
                    name: "Date of Birth",
                    text2: "20/10/2025",
                    onTap: () {},
                  ),
                  Divider(thickness: 0.5),
                  userRow(
                    name: "Weight",
                    text2: "56 Kg",
                    onTap: () {},
                  ),
                  Divider(thickness: 0.5),
                  userRow(
                    name: "Height",
                    text2: "5’ 10’’",
                    onTap: () {},
                  ),
                ],
              ),
            ),


          ],
        ),
      ),
    );
  }

  Widget userRow({
    required String name,
    required String text2,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [

            Expanded(
              child: MyText(
                text: name,
                size: 16,
                weight: FontWeight.w700,
                color: kBlackColor,
              ),
            ),
            MyText(
              text: text2,
              size: 14,
              weight: FontWeight.w600,
              color: kTextColor,
            ),
              SizedBox(width: 5,),
               Icon(Icons.arrow_forward_ios_rounded, size: 18),
          ],
        ),
      ),
    );
  }
}
