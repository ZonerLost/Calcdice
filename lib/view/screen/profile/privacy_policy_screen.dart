import 'package:caldice/config/constants/app_sizes.dart';
import 'package:caldice/view/custom/custom_appbar.dart';
import 'package:caldice/view/custom/my_text_widget.dart';
import 'package:flutter/material.dart';

import '../../../config/constants/app_colors.dart';



class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Privacy Policy",
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:AppSizes.DEFAULT,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyText(
                text: "Last updated Dec 23,2035",
                size: 14,
                weight: FontWeight.w600,
                color: Colors.black.withValues(alpha: 0.60),
              ),
              SizedBox(height: 5,),
              MyText(
                text: "Introduction",
                size: 18,
                weight: FontWeight.w600,
                color: kBlackColor,
              ),
              SizedBox(height: 3,),
              MyText(
                text: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut"
                    " labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris"
                    " nisi ut aliquip ex ea commodo consequat.\n\n"
                    "Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.",
                size: 14,
                weight: FontWeight.w500,
                color: Colors.black.withValues(alpha: 0.60),
              ),
              SizedBox(height: 5,),
              MyText(
                text: "Introduction",
                size: 18,
                weight: FontWeight.w600,
                color: kBlackColor,
              ),
              SizedBox(height: 3,),
              MyText(
                text: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut"
                    " labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris"
                    " nisi ut aliquip ex ea commodo consequat.\n\n"
                    "Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.",
                size: 14,
                weight: FontWeight.w500,
                color: Colors.black.withValues(alpha: 0.60),
              ),
              SizedBox(height: 15,),
              MyText(
                text: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut"
                    " labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris"
                    " nisi ut aliquip ex ea commodo consequat.\n\n"
                    "Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.",
                size: 14,
                weight: FontWeight.w500,
                color: Colors.black.withValues(alpha: 0.60),
              ),
              SizedBox(height: 3,),
              MyText(
                text: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut"
                    " labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris"
                    " nisi ut aliquip ex ea commodo consequat.\n\n"
                    "Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.",
                size: 14,
                weight: FontWeight.w500,
                color: Colors.black.withValues(alpha: 0.60),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
