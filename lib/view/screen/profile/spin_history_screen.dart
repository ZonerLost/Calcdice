import 'package:caldice/config/constants/app_sizes.dart';
import 'package:caldice/view/custom/common_image_view_widget.dart';
import 'package:caldice/view/custom/custom_appbar.dart';
import 'package:caldice/view/custom/my_text_widget.dart';
import 'package:flutter/material.dart';

import '../../../config/constants/app_colors.dart';
import '../../../generated/assets.dart';


class SpinHistoryScreen extends StatelessWidget {
  const SpinHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Spin History",
        actions: [

          MyText(
            text: "Respin",
            size: 16,
            weight: FontWeight.w600,
            color: kPrimaryColor,
          ),
          SizedBox(width: 15,),
        ],
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Padding(
          padding: AppSizes.DEFAULT,
          child: Column(
            children: [
              ListView.builder(
                itemCount: 10,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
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
                                text: "Grilled Chicken Breast",
                                size: 16,
                                weight: FontWeight.w600,
                                color: kBlackColor,
                              ),
                              SizedBox(height: 5,),
                              MyText(
                                text: "Spin Time : 12:22 AM",
                                size: 12,
                                weight: FontWeight.w600,
                                color: kTextColor,
                              ),

                            ],
                          )
                        ],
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
