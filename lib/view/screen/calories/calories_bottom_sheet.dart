import 'package:caldice/generated/assets.dart';
import 'package:caldice/view/custom/common_image_view_widget.dart';
import 'package:caldice/view/custom/my_textfeild.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../config/constants/app_colors.dart';
import '../../custom/custom_dropdown.dart';
import '../../custom/my_button.dart';
import '../../custom/my_text_widget.dart';



class CaloriesBottomSheet{

  static void addWaterIntakeManually(BuildContext context) {
    final RxString selectedGender = '50 ml'.obs;
    final List<String> genderList = ['50 ml', '150 ml', '250 ml'];
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent, // make background transparent
      builder: (BuildContext context) {
        return Container(
          decoration: BoxDecoration(
            color: kBackGroundColor,
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyText(
                text: "Add Water Intake Manually",
                size: 18,
                weight: FontWeight.w600,
                color: kBlackColor,
              ),
              SizedBox(height: 8,),
              MyText(
                text: "Please add the correct information to add your daily water intake.",
                size: 14,
                weight: FontWeight.w600,
                color: kTextColor,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Divider(thickness: 0.5,),
              ),
              MyTextField(
                label: "Date",
                labelColor: kTextColor,
                hint: "Oct 23, 2025",
                hintColor: kBlackColor,
                isReadOnly: true,
                suffix: Padding(
                  padding: const EdgeInsets.all(10),
                  child: CommonImageView(svgPath: Assets.svgC1,),
                ),
              ),
              Obx(() => CustomDropDown(
                hint: '50 ml',
                labelText: 'Water Intake',
                items: genderList,
                selectedValue: selectedGender.value,
                onChanged: (value) {
                  selectedGender.value = value;
                },
              )),
              SizedBox(height: 20,),
              MyButton(onTap: (){
                Get.back();
              }, buttonText: "Add")
            ],
          ),
        );
      },
    );
  }

}
