import 'package:caldice/config/constants/app_sizes.dart';
import 'package:caldice/view/custom/custom_appbar.dart';
import 'package:caldice/view/custom/my_textfeild.dart';
import 'package:flutter/material.dart';

import '../../../config/constants/app_colors.dart';
import '../../../generated/assets.dart';
import '../../custom/common_image_view_widget.dart';
import '../../custom/my_button.dart';
import '../../custom/my_text_widget.dart';


class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Edit Profile",
      ),
      body: Padding(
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
                    svgPath: Assets.svgProfile,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MyText(
                          text: "Upload Profile Photo",
                          size: 16,
                          weight: FontWeight.w700,
                          color: kBlackColor,
                        ),
                        SizedBox(height: 4),
                        MyText(
                          text: "File size (100 mb max)",
                          size: 12,
                          weight: FontWeight.w600,
                          color:Colors.black.withValues(alpha: 0.60),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: ShapeDecoration(
                      color: kPrimaryLightColor,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(
                          width: 1,
                          color: kPrimaryColor,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Row(
                      children: [
                        MyText(
                          text: "Upload",
                          size: 14,
                          weight: FontWeight.w600,
                          color: kPrimaryColor,
                        ),
                        SizedBox(width: 5,),
                        Icon(Icons.keyboard_arrow_down_sharp,color: kPrimaryColor,)
                      ],
                    ),
                  )
                ],
              ),
            ),
            SizedBox(height: 10),
            Divider(thickness: 0.5,),
            SizedBox(height: 10,),
            Align(
              alignment: Alignment.topLeft,
              child: MyText(
                text: "PERSONAL INFORMATION",
                size: 12,
                weight: FontWeight.w600,
                color: Colors.black.withValues(alpha: 0.60),
              ),
            ),
            SizedBox(height: 15),
            MyTextField(
              isReadOnly: true,
              hint: "Kevin Backer",
              hintColor: Colors.black,
            ),
            MyTextField(
              isReadOnly: true,
              hint: "kevinbacker234@gmail.com",
              hintColor: Colors.black,
            ),
            Spacer(),
            MyButton(onTap: (){}, buttonText: "Update"),

          ],
        ),
      ),
    );
  }
}
