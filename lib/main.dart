import 'package:caldice/view/screen/auth/create_account_screen.dart';
import 'package:caldice/view/screen/auth/forget_screen.dart';
import 'package:caldice/view/screen/auth/login_screen.dart';
import 'package:caldice/view/screen/auth/otp_verification_screen.dart';
import 'package:caldice/view/screen/auth/reset_password_screen.dart';
import 'package:caldice/view/screen/bottom_nav_bar/bottom_nav_bar_screen.dart';
import 'package:caldice/view/screen/calories/add_food_manaually_calories_screen.dart';
import 'package:caldice/view/screen/calories/calories_chart.dart';
import 'package:caldice/view/screen/calories/calories_tracker_screen.dart';
import 'package:caldice/view/screen/chatbot/chat_bot_screen.dart';
import 'package:caldice/view/screen/complete_profile/complete_profile_screen.dart';
import 'package:caldice/view/screen/home/game_dice_screen.dart';
import 'package:caldice/view/screen/home/home_screen.dart';
import 'package:caldice/view/screen/home/recipe_detail_screen.dart';
import 'package:caldice/view/screen/home/restaurants_detail_screen.dart';
import 'package:caldice/view/screen/home/roll_dice_result_screen.dart';
import 'package:caldice/view/screen/home/roll_dice_screen.dart';
import 'package:caldice/view/screen/home/search_screen.dart';
import 'package:caldice/view/screen/notification/notification_screen.dart';
import 'package:caldice/view/screen/profile/account_setting_screen.dart';
import 'package:caldice/view/screen/profile/change_password_screen.dart';
import 'package:caldice/view/screen/profile/edit_profile_screen.dart';
import 'package:caldice/view/screen/profile/help_and_support_screen.dart';
import 'package:caldice/view/screen/profile/language_screen.dart';
import 'package:caldice/view/screen/profile/privacy_policy_screen.dart';
import 'package:caldice/view/screen/profile/profile_screen.dart';
import 'package:caldice/view/screen/profile/profile_subscription_screen.dart';
import 'package:caldice/view/screen/profile/spin_history_screen.dart';
import 'package:caldice/view/screen/profile/term_condition_screen.dart';
import 'package:caldice/view/screen/subscriptions/subscription_screen.dart';
import 'package:caldice/view/splash_service/onboarding_screen.dart';
import 'package:caldice/view/splash_service/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'config/constants/app_colors.dart';
import 'config/constants/app_fonts.dart';
import 'controller/select_role_controller/select_role_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  //await UserSimplePreferences.init();
  // ✅ Set bottom navigation bar color globally
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: Colors.transparent, // Optional
      statusBarIconBrightness: Brightness.dark, // Optional
      systemNavigationBarColor: Colors.black, // Bottom nav bar color
      systemNavigationBarIconBrightness: Brightness.light, // Icons color
    ),
  );

  Get.put(SelectRoleController());
  runApp(MyApp());
}

final String dummyImage2 = 'https://images.unsplash.com/photo-1494976388531-d1058494cdd8?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D';
final String dummyImage1 = 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150&h=150&fit=crop&crop=face';
final String dummyImage = 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?q=80&w=1974&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D';


class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      debugShowMaterialGrid: false,
      title: "Passion Port",
      theme: ThemeData(
        fontFamily: AppFonts.satoshi,
        useMaterial3: true,
        scaffoldBackgroundColor: kBackGroundColor,
        appBarTheme: AppBarTheme(backgroundColor: kBackGroundColor),
      ),
      home: SplashScreen(),
      defaultTransition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 500),
    );
  }
}
