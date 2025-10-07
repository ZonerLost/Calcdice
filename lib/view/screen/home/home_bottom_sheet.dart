import 'package:caldice/view/custom/my_textfeild.dart';
import 'package:caldice/view/screen/home/game_dice_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../config/constants/app_colors.dart';
import '../../custom/custom_dropdown.dart';
import '../../custom/my_button.dart';
import '../../custom/my_text_widget.dart';



class HomeBottomSheet {
  static void filterBottomSheet(BuildContext context) {
    final RxString selectedCuisine = 'Mexican'.obs;
    final List<String> cuisineList = ['Mexican', 'Mexican1', 'Mexican2'];

    final RxString selectedMeal = 'Breakfast'.obs;
    final List<String> mealList = ['Breakfast', 'Breakfast1', 'Breakfast2'];

    final RxString selectedDietary = 'Vegetarian'.obs;
    final List<String> dietaryList = ['Vegetarian', 'Vegetarian1', 'Vegetarian2'];

    final RxString selectedCookingTime = 'Under 15 mins'.obs;
    final List<String> cookingTimeList = ['Under 15 mins', 'Under 25 mins', 'Under 35 mins'];

    final RxString selectedCalories = '400 kcal'.obs;
    final List<String> caloriesList = ['400 kcal', '600 kcal', '800 kcal'];

    final RxString selectedDifficulty = 'Medium'.obs;
    final List<String> difficultyList = ['Easy', 'Medium', 'Hard'];

    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      backgroundColor: Colors.white,
      isScrollControlled: true,
      builder: (context) {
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
                text: "Select Filters",
                size: 18,
                weight: FontWeight.w600,
                color: kBlackColor,
              ),
              SizedBox(height: 8,),
              MyText(
                text: "Please select the filters as per your preferences.",
                size: 14,
                weight: FontWeight.w600,
                color: kTextColor,
                textAlign: TextAlign.center,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Divider(thickness: 0.5,),
              ),
              Obx(() => CustomDropDown(
                hint: 'Mexican',
                labelText: 'Cuisine Type',
                items: cuisineList,
                selectedValue: selectedCuisine.value,
                onChanged: (value) {
                  selectedCuisine.value = value;
                },
              )),
              Obx(() => CustomDropDown(
                hint: 'Breakfast',
                labelText: 'Meal Type',
                items: mealList,
                selectedValue: selectedMeal.value,
                onChanged: (value) {
                  selectedMeal.value = value;
                },
              )),
              Obx(() => CustomDropDown(
                hint: 'Vegetarian',
                labelText: 'Dietary Preference',
                items: dietaryList,
                selectedValue: selectedDietary.value,
                onChanged: (value) {
                  selectedDietary.value = value;
                },
              )),
              Obx(() => CustomDropDown(
                hint: 'Under 15 mins',
                labelText: 'Cooking Time',
                items: cookingTimeList,
                selectedValue: selectedCookingTime.value,
                onChanged: (value) {
                  selectedCookingTime.value = value;
                },
              )),
              Obx(() => CustomDropDown(
                hint: '400 kcal',
                labelText: 'Calories per serving',
                items: caloriesList,
                selectedValue: selectedCalories.value,
                onChanged: (value) {
                  selectedCalories.value = value;
                },
              )),
              Obx(() => CustomDropDown(
                hint: 'Medium',
                labelText: 'Difficulty level',
                items: difficultyList,
                selectedValue: selectedDifficulty.value,
                onChanged: (value) {
                  selectedDifficulty.value = value;
                },
              )),
              SizedBox(height: 20,),
              Row(
                children: [
                  Expanded(
                    child: MyButton(
                        onTap: (){
                      Get.back();
                    },
                        buttonText: "Reset",
                      backgroundColor: kQuaternaryColor,
                      fontColor: kTextColor,
                    ),
                  ),
                  SizedBox(width: 10,),
                  Expanded(
                    child: MyButton(onTap: (){
                      Get.back();
                    }, buttonText: "Apply Filters"),
                  ),
                ],
              )
            ],
          ),
        );
      },
    );
  }




  static void addPeople(BuildContext context) {
    final RxString selectedGender = '4'.obs;
    final List<String> genderList = ['0', '1', '2'];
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
                text: "Select Peoples",
                size: 18,
                weight: FontWeight.w600,
                color: kBlackColor,
              ),
              SizedBox(height: 8,),
              MyText(
                text: "Please select the number of peoples who are playing.",
                size: 14,
                weight: FontWeight.w600,
                color: kTextColor,
                textAlign: TextAlign.center,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Divider(thickness: 0.5,),
              ),
              Obx(() => CustomDropDown(
                hint: '4',
                labelText: 'Select number of peoples',
                items: genderList,
                selectedValue: selectedGender.value,
                onChanged: (value) {
                  selectedGender.value = value;
                },
              )),
              SizedBox(height: 20,),
              MyButton(onTap: (){
                Get.back();
                addPeopleNames(context);
              }, buttonText: "Continue")
            ],
          ),
        );
      },
    );
  }


  static void addPeopleNames(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent, // make background transparent
      builder: (BuildContext context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: SingleChildScrollView(
            child: Container(
              decoration: BoxDecoration(
                color: kBackGroundColor,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyText(
                    text: "Add Peoples Name",
                    size: 18,
                    weight: FontWeight.w600,
                    color: kBlackColor,
                  ),
                  SizedBox(height: 8,),
                  MyText(
                    text: "Please add the names of the playing peoples.",
                    size: 14,
                    weight: FontWeight.w600,
                    color: kTextColor,
                    textAlign: TextAlign.center,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Divider(thickness: 0.5,),
                  ),
                  MyTextField(
                    label: "Name 1",
                    hint: "Kevin backer",
                    labelColor: kTextColor,
                    hintColor: kBlackColor,
                  ),
                  MyTextField(
                    label: "Name 2",
                    hint: "Kevin backer",
                    labelColor: kTextColor,
                    hintColor: kBlackColor,
                  ),
                  MyTextField(
                    label: "Name 3",
                    hint: "Kevin backer",
                    labelColor: kTextColor,
                    hintColor: kBlackColor,
                  ),
                  MyTextField(
                    label: "Name 4",
                    hint: "Kevin backer",
                    labelColor: kTextColor,
                    hintColor: kBlackColor,
                  ),

                  SizedBox(height: 20,),
                  MyButton(onTap: (){
                    Get.back();
                    Get.to(()=>GameDiceScreen());
                  }, buttonText: "Let’s roll")
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
