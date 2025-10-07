import 'package:caldice/config/constants/app_fonts.dart';
import 'package:caldice/config/constants/app_sizes.dart';
import 'package:caldice/view/custom/common_image_view_widget.dart';
import 'package:caldice/view/custom/my_button.dart';
import 'package:caldice/view/custom/my_textfeild.dart';
import 'package:caldice/view/screen/auth/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../config/constants/app_colors.dart';
import '../../../generated/assets.dart';
import '../../custom/my_text_widget.dart';
import 'package:simple_ruler_picker/simple_ruler_picker.dart';
import 'package:wheel_slider/wheel_slider.dart';

class CompleteProfileScreen extends StatelessWidget {
  CompleteProfileScreen({super.key});

  // 👇 reactive current step
  final RxInt currentStep = 0.obs;

  // 👇 your 5 step widgets
  final List<Widget> steps = [
    _stepOne(),
    _stepTwo(),
    _stepThird(),
    _stepFourth(),
    _stepFive(),
  ];

  void nextStep() {
    if (currentStep.value < 4) {
      currentStep.value++;
    } else {
      Get.to(() => LoginScreen());
    }
  }

  void previousStep(BuildContext context) {
    if (currentStep.value > 0) {
      currentStep.value--;
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        title: Obx(() {
          double progress = (currentStep.value + 1) / steps.length;
          return Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () => previousStep(context),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.grey.shade300,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Colors.orange,
                    ),
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 12.0),
                child: MyText(
                  text: "Step ${currentStep.value + 1}",
                  size: 16,
                  weight: FontWeight.w600,
                  color: kPrimaryColor,
                ),
              ),
            ],
          );
        }),
      ),
      bottomNavigationBar: Padding(
        padding: AppSizes.DEFAULT,
        child: MyButton(
          onTap: () {
            nextStep();
          },
          buttonText: "Continue",
        ),
      ),
      body: Obx(() => steps[currentStep.value]), // 👈 reactive body
    );
  }
}

_stepOne() {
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
  return Padding(
    padding: AppSizes.DEFAULT,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyText(
          text: "What’s your speaking \nlanguage?",
          size: 24,
          weight: FontWeight.w600,
          color: kBlackColor,
        ),
        SizedBox(height: 20),
        ListView.builder(
          itemCount: languages.length,
          shrinkWrap: true,
          physics: const BouncingScrollPhysics(),
          itemBuilder: (context, index) {
            return Obx(() {
              final isSelected = selectedIndex.value == index;
              final isLast = index == languages.length - 1;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: GestureDetector(
                  onTap: () {
                    selectedIndex.value = index;
                  },
                  child: Container(
                    padding: AppSizes.DEFAULT,
                    decoration: ShapeDecoration(
                      color: kQuaternaryColor,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(
                          width: 1,
                          color: isSelected
                              ? kPrimaryColor
                              : Colors.transparent,
                        ),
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
                        if (isSelected)
                          Container(
                            width: 16,
                            height: 16,
                            decoration: ShapeDecoration(
                              shape: const OvalBorder(
                                side: BorderSide(
                                  width: 3,
                                  color: kPrimaryColor,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              );
            });
          },
        ),
      ],
    ),
  );
}

_stepTwo() {
  final languages = [
    {"title": "Vegan"},
    {"title": "Vegetarian"},
    {"title": "Patrician"},
    {"title": "Paleo"},
    {"title": "Low carbs"},
    {"title": "Keto"},
    {"title": "None"},
    // Last item (transparent)
  ];

  final selectedIndex = 0.obs;
  return Padding(
    padding: AppSizes.DEFAULT,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyText(
          text: "Do you follow any of the following diets?",
          size: 24,
          weight: FontWeight.w600,
          color: kBlackColor,
        ),
        SizedBox(height: 20),
        ListView.builder(
          itemCount: languages.length,
          shrinkWrap: true,
          physics: const BouncingScrollPhysics(),
          itemBuilder: (context, index) {
            return Obx(() {
              final isSelected = selectedIndex.value == index;
              final isLast = index == languages.length - 1;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: GestureDetector(
                  onTap: () {
                    selectedIndex.value = index;
                  },
                  child: Container(
                    padding: AppSizes.DEFAULT,
                    decoration: ShapeDecoration(
                      color: kQuaternaryColor,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(
                          width: 1,
                          color: isSelected
                              ? kPrimaryColor
                              : Colors.transparent,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Row(
                      children: [
                        MyText(
                          text: languages[index]["title"]!,
                          size: 16,
                          weight: FontWeight.w600,
                          color: isSelected ? kPrimaryColor : Colors.black,
                        ),
                        const Spacer(),
                        if (isSelected)
                          Container(
                            width: 16,
                            height: 16,
                            decoration: ShapeDecoration(
                              shape: const OvalBorder(
                                side: BorderSide(
                                  width: 3,
                                  color: kPrimaryColor,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              );
            });
          },
        ),
      ],
    ),
  );
}

_stepThird() {
  final languages = [
    {"title": "Twice a day"},
    {"title": "Once a day"},
    {"title": "Regular"},
    {"title": "Occasionally"},
  ];

  final selectedIndex = 0.obs;
  return Padding(
    padding: AppSizes.DEFAULT,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyText(
          text: "How often do you cook on regular basis?",
          size: 24,
          weight: FontWeight.w600,
          color: kBlackColor,
        ),
        SizedBox(height: 20),
        ListView.builder(
          itemCount: languages.length,
          shrinkWrap: true,
          physics: const BouncingScrollPhysics(),
          itemBuilder: (context, index) {
            return Obx(() {
              final isSelected = selectedIndex.value == index;
              final isLast = index == languages.length - 1;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: GestureDetector(
                  onTap: () {
                    selectedIndex.value = index;
                  },
                  child: Container(
                    padding: AppSizes.DEFAULT,
                    decoration: ShapeDecoration(
                      color: kQuaternaryColor,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(
                          width: 1,
                          color: isSelected
                              ? kPrimaryColor
                              : Colors.transparent,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Row(
                      children: [
                        MyText(
                          text: languages[index]["title"]!,
                          size: 16,
                          weight: FontWeight.w600,
                          color: isSelected ? kPrimaryColor : Colors.black,
                        ),
                        const Spacer(),
                        if (isSelected)
                          Container(
                            width: 16,
                            height: 16,
                            decoration: ShapeDecoration(
                              shape: const OvalBorder(
                                side: BorderSide(
                                  width: 3,
                                  color: kPrimaryColor,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              );
            });
          },
        ),
      ],
    ),
  );
}

_stepFourth() {
  return Padding(
    padding: AppSizes.DEFAULT,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyText(
          text: "What is your Date of Birth?",
          size: 24,
          weight: FontWeight.w600,
          color: kBlackColor,
        ),
        SizedBox(height: 20),
        MyTextField(
          isReadOnly: true,
          hint: "10/10/2025",
          suffix: Padding(
            padding: const EdgeInsets.all(10),
            child: CommonImageView(svgPath: Assets.svgCalander),
          ),
        ),
      ],
    ),
  );
}

_stepFive() {
  final RxString selectedUnit = "Kg".obs;
  final RxString selectedLength = "Cm".obs;
  return Padding(
    padding: AppSizes.DEFAULT,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyText(
          text: "What is your Weight & Height?",
          size: 24,
          weight: FontWeight.w600,
          color: kBlackColor,
        ),
        SizedBox(height: 30),
        Align(
          alignment: Alignment.topRight,
          child: Obx(
            () => Container(
              height: 38,
              decoration: ShapeDecoration(
                color: kQuaternaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildUnitButton("Kg", selectedUnit.value == "Kg", () {
                    selectedUnit.value = "Kg";
                  }),
                  _buildUnitButton("lbs", selectedUnit.value == "lbs", () {
                    selectedUnit.value = "lbs";
                  }),
                ],
              ),
            ),
          ),
        ),
        WeightPickerScreen(text: "kg"),
        SizedBox(height: 40),
        Align(
          alignment: Alignment.topRight,
          child: Obx(
            () => Container(
              height: 38,
              decoration: ShapeDecoration(
                color: kQuaternaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildUnitButton("Cm", selectedLength.value == "Cm", () {
                    selectedUnit.value = "Cm";
                  }),
                  _buildUnitButton("Inch", selectedLength.value == "Inch", () {
                    selectedUnit.value = "Inch";
                  }),
                ],
              ),
            ),
          ),
        ),
        WeightPickerScreen(text: "Cm"),
      ],
    ),
  );
}

Widget _buildUnitButton(String text, bool isSelected, VoidCallback onTap) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: 53,
      height: 32,
      decoration: ShapeDecoration(
        color: isSelected ? kPrimaryColor : Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      ),
      child: Center(
        child: MyText(
          text: text,
          size: 14,
          weight: FontWeight.w600,
          color: isSelected ? kQuaternaryColor : kTextColor,
        ),
      ),
    ),
  );
}

class WeightPickerScreen extends StatelessWidget {
  String text;
  WeightPickerScreen({super.key, required this.text});

  final RxInt selectedWeight = 128.obs;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Big Number with "kg"
        Obx(
          () => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "${selectedWeight.value}",
                style: TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  fontFamily: AppFonts.satoshi,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                text,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.grey,
                  fontFamily: AppFonts.satoshi,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Wheel Slider
        Obx(
          () => WheelSlider(
            totalCount: 200 - 30 + 1, // 30 to 200 range (171 items)
            initValue: selectedWeight.value - 30, // Convert to 0-based index
            horizontal: true,
            isInfinite: true,
            pointerHeight: 80,
            perspective: 0.004,
            itemSize: 10,
            lineColor: Color(0xFFB9BBBE),
            pointerColor: kPrimaryColor,
            customPointer: Container(
              width: 12,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                color: kPrimaryColor,
              ),
            ),
            onValueChanged: (val) {
              selectedWeight.value = val + 30;
            },
          ),
        ),
      ],
    );
  }
}
