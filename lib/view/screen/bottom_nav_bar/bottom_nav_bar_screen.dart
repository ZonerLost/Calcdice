import 'package:caldice/view/screen/calories/calories_tracker_screen.dart';
import 'package:caldice/view/screen/chatbot/chat_bot_screen.dart';
import 'package:caldice/view/screen/profile/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../config/constants/app_colors.dart';
import '../../../config/constants/app_fonts.dart';
import '../../../generated/assets.dart';
import '../../custom/common_image_view_widget.dart';
import '../../custom/my_text_widget.dart';
import '../chatbot/drawer_widget.dart';
import '../home/home_bottom_sheet.dart';
import '../home/home_screen.dart';

class BottomNavBarScreen extends StatelessWidget {
  final RxInt currentIndex = 0.obs;

  BottomNavBarScreen({super.key});

  final List<Map<String, dynamic>> items = [
    {
      'selected': Assets.imagesHomeSelected,
      'unselected': Assets.imagesHomeUnselected,
      'label': 'Home',
    },
    {
      'selected': Assets.imagesCaloriesSelected,
      'unselected': Assets.imagesCaleriesUnselected,
      'label': 'Calories',
    },
    {
      'selected': Assets.imagesPopup,
      'unselected': Assets.imagesPopup,
      'label': '', // index 2 → only image
    },
    {
      'selected': Assets.imagesChatbotSelected,
      'unselected': Assets.imagesChatbotIconUnselected,
      'label': 'Chat',
    },
    {
      'selected': Assets.imagesProfileselected,
      'unselected': Assets.imagesProfileselected,
      'label': 'Profile',
    },
  ];

  final List<Widget> screens = [
    HomeScreen(),
    CaloriesTrackerScreen(),
    HomeScreen(),
    ChatBotScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: currentIndex.value == 3
            ? AppBar(
                automaticallyImplyLeading: false,
                centerTitle: false,
                backgroundColor: kQuaternaryColor,
                titleSpacing: 0,
                leading: Builder(
                  builder: (context) => InkWell(
                    onTap: () => Scaffold.of(context).openDrawer(),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: CommonImageView(svgPath: Assets.svgDrawer),
                    ),
                  ),
                ),
                title: MyText(
                  text: "AI Assistant",
                  size: 20,
                  weight: FontWeight.w600,
                  color: kBlackColor,
                  fontFamily: AppFonts.satoshi,
                ),
              )
            : null,
        drawer: const ChatHistoryDrawer(),
        body: screens[currentIndex.value],
        bottomNavigationBar: Container(
          height: 75,
          decoration: const BoxDecoration(
            color: kQuaternaryColor,
            boxShadow: [
              BoxShadow(
                color: Color(0x1E000000),
                blurRadius: 20,
                offset: Offset(0, 0),
                spreadRadius: 0,
              ),
            ],
          ),
          child: BottomNavigationBar(
            elevation: 0,
            backgroundColor: Colors.transparent,
            type: BottomNavigationBarType.fixed,
            currentIndex: currentIndex.value,
            selectedFontSize: 12,
            unselectedFontSize: 12,
            selectedItemColor: kPrimaryColor,
            unselectedItemColor: kPrimaryColor,
            onTap: (index) {
              currentIndex.value = index;
              if (index == 2) {
                HomeBottomSheet.addPeople(context);
              }
            },
            items: List.generate(items.length, (index) {
              final bool isSelected = currentIndex.value == index;
              final double iconSize = index == 2 ? 44 : 27;

              return BottomNavigationBarItem(
                label: '',
                activeIcon: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      isSelected
                          ? items[index]['selected']
                          : items[index]['unselected'],
                      width: iconSize,
                    ),
                    if (index != 2)
                      MyText(
                        text: items[index]['label'],
                        size: 14,
                        weight: FontWeight.w600,
                        color: kPrimaryColor,
                      ),
                  ],
                ),
                icon: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(items[index]['unselected'], width: iconSize),
                    if (index != 2)
                      MyText(
                        text: items[index]['label'],
                        size: 14,
                        weight: FontWeight.w600,
                        color: kTextColor,
                      ),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
