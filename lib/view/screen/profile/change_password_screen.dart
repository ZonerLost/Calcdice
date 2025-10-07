import 'package:caldice/config/constants/app_sizes.dart';
import 'package:caldice/view/custom/custom_appbar.dart';
import 'package:caldice/view/custom/my_button.dart';
import 'package:caldice/view/custom/my_textfeild.dart';
import 'package:flutter/material.dart';


class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Change Password",
      ),
      body: Padding(
        padding: AppSizes.DEFAULT,
        child: Column(
          children: [
            MyTextField(
              hint: "current password",
              marginBottom: 8,
            ),
            Divider(thickness: 0.5,),
            SizedBox(height: 8,),
            MyTextField(
              hint: "create new password",
            ),
            MyTextField(
              hint: "confirm new password",
            ),
            Spacer(),
            MyButton(onTap: (){}, buttonText: "Update"),

          ],
        ),
      ),
    );
  }
}
