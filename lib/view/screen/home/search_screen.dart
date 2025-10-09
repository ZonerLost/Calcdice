import 'package:caldice/config/constants/app_sizes.dart';
import 'package:caldice/view/custom/my_text_widget.dart';
import 'package:caldice/view/custom/my_textfeild.dart';
import 'package:caldice/view/screen/home/restaurants_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../config/constants/app_colors.dart';
import '../../../generated/assets.dart';
import '../../custom/common_image_view_widget.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, String>> recentSearches = [
    {
      'name': 'Le petit Jardin',
      'cuisine': 'California',
      'delivery': 'Delivery Available',
      'emoji': '🍜',
    },
    {
      'name': "Domino's",
      'cuisine': 'California',
      'delivery': 'Delivery Available',
      'emoji': '🍕',
    },
    {
      'name': 'The Chicken House',
      'cuisine': 'California',
      'delivery': 'Delivery Available',
      'emoji': '🍗',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackGroundColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with search bar
            Padding(
              padding: EdgeInsets.all(8),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: MyTextField(
                      controller: _searchController,
                      hint: "Search here...",
                      filledColor: kBackGroundColor,
                      marginBottom: 0,
                      radius: 25,
                      prefix: Padding(
                        padding: const EdgeInsets.all(10),
                        child: CommonImageView(
                          svgPath: Assets.svgSearch,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            // Recent Search Section
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const Text(
                    'RECENT SEARCH',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...recentSearches.map(
                    (restaurant) => RestaurantCard(
                      name: restaurant['name']!,
                      cuisine: restaurant['cuisine']!,
                      delivery: restaurant['delivery']!,
                      emoji: restaurant['emoji']!,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}

class RestaurantCard extends StatelessWidget {
  final String name;
  final String cuisine;
  final String delivery;
  final String emoji;

  const RestaurantCard({
    Key? key,
    required this.name,
    required this.cuisine,
    required this.delivery,
    required this.emoji,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          // Restaurant Image/Emoji
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.orange[50],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(emoji, style: const TextStyle(fontSize: 32)),
            ),
          ),
          const SizedBox(width: 12),
          // Restaurant Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyText(
                  text: name,
                  size: 16,
                  weight: FontWeight.w600,
                  color: kBlackColor,
                ),
                const SizedBox(height: 4),
                MyText(
                  text: '$cuisine | $delivery',
                  size: 12,
                  weight: FontWeight.w500,
                  color: kTextColor,
                ),
              ],
            ),
          ),
          // Google Map button
          GestureDetector(
            onTap: (){
              Get.to(()=>RestaurantsDetailScreen());          },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
              child: MyText(
                text: 'Google Map',
                size: 12,
                weight: FontWeight.w600,
                color: kBlackColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
