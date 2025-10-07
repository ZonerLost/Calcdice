import 'package:caldice/view/custom/common_image_view_widget.dart';
import 'package:caldice/view/custom/my_button.dart';
import 'package:caldice/view/custom/my_text_widget.dart';
import 'package:caldice/view/custom/my_textfeild.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../config/constants/app_colors.dart';
import '../../../generated/assets.dart';

class SubscriptionBottomSheet {
  static void selectPaymentMethod(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent, // make background transparent
      builder: (BuildContext context) {
        return Container(
          margin: const EdgeInsets.all(20), // ✅ margin around sheet
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              MyText(
                text: "Select Payment Method",
                size: 24,
                weight: FontWeight.w600,
                color: kBlackColor,
              ),
              SizedBox(height: 8,),
              MyText(
                text: "Please choose the suitable payment method to complete the transaction.",
                size: 14,
                weight: FontWeight.w600,
                color: kTextColor,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20,),
              PaymentSelector(),
              SizedBox(height: 20,),
              MyButton(onTap: (){
                Get.back();
                cardInformation(context);
              }, buttonText: "Continue")
            ],
          ),
        );
      },
    );
  }
  static void cardInformation(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent, // make background transparent
      builder: (BuildContext context) {
        return Container(
          margin: const EdgeInsets.all(20), // ✅ margin around sheet
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              MyText(
                text: "Account Created!",
                size: 24,
                weight: FontWeight.w600,
                color: kBlackColor,
              ),
              SizedBox(height: 8,),
              MyText(
                text: "Please enter the card information mention on your debit or credit card.",
                size: 14,
                weight: FontWeight.w600,
                color: kTextColor,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20,),
              MyTextField(
                label: "Card Number",
                hint: "**** - **** - **** - *",
                filledColor: Color(0xFFF4F4F4),
                suffix: Padding(
                  padding: const EdgeInsets.all(15),
                  child: CommonImageView(svgPath: Assets.svgLogosMastercard,),
                ),
              ),
              MyTextField(
                label: "Card Holder Name",
                hint: "e.g. kevin backer",
                filledColor: Color(0xFFF4F4F4),
              ),
              Row(
                children: [
                  Expanded(
                    child: MyTextField(
                      label: "Expiry Date",
                      hint: "MM/YYYY",
                      filledColor: Color(0xFFF4F4F4),
                    ),
                  ),
                  SizedBox(width: 10,),
                  Expanded(
                    child: MyTextField(
                      label: "CVV",
                      hint: "e.g. 123",
                      filledColor: Color(0xFFF4F4F4),
                    ),
                  ),
                ],
              ),
              MyButton(onTap: (){
                Get.back();
              }, buttonText: "Confirm")
            ],
          ),
        );
      },
    );
  }

}





class PaymentSelector extends StatelessWidget {
  final RxInt selectedIndex = 0.obs; // 0 = Debit/Credit, 1 = Apple Pay

  PaymentSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => Column(
      children: [
        _buildOption(
          index: 0,
          title: "Debit/Credit , VISA, Mastercard",
          selectedIndex: selectedIndex,
        ),
        const SizedBox(height: 10),
        _buildOption(
          index: 1,
          title: "Apple Pay",
          selectedIndex: selectedIndex,
        ),
      ],
    ));
  }

  Widget _buildOption({
    required int index,
    required String title,
    required RxInt selectedIndex,
  }) {
    final bool isSelected = selectedIndex.value == index;

    return GestureDetector(
      onTap: () => selectedIndex.value = index,
      child: Container(
        width: double.infinity,
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: ShapeDecoration(
          color: isSelected ? kQuaternaryColor : const Color(0xFFF4F4F4),
          shape: RoundedRectangleBorder(
            side: isSelected
                ? const BorderSide(width: 1, color: kPrimaryColor)
                : BorderSide.none,
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 16,
              height: 16,
              decoration: ShapeDecoration(
                color: isSelected ? kQuaternaryColor : kQuaternaryColor,
                shape: OvalBorder(
                  side: isSelected
                      ? const BorderSide(width: 3, color: kPrimaryColor)
                      : BorderSide.none,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isSelected ? kPrimaryColor : kBlackColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
