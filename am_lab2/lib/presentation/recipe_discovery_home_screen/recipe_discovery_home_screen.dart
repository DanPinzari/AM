import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_icon_button.dart';
import '../../widgets/custom_search_view.dart';
import './widgets/new_recipe_card_widget.dart';
import './widgets/recipe_card_widget.dart';

class RecipeDiscoveryHomeScreen extends StatelessWidget {
  final TextEditingController searchController = TextEditingController();
  final List<String> categories = [
    'All',
    'Indian',
    'Italian',
    'Asian',
    'Chinese',
    'Fruit',
    'Vegetables',
    'Protein',
    'Cereal',
    'Local Dishes'
  ];

  final List<Map<String, dynamic>> recipeCards = [
    {
      "title": "Classic Greek Salad",
      "time": "15 Mins",
      "rating": "4.5",
      "image": ImageConstant.imgMaeMuH5hj8qv2tx4Unsplash,
      "isBookmarked": true,
    },
    {
      "title": "Crunchy Nut Coleslaw",
      "time": "10 Mins",
      "rating": "3.5",
      "image": ImageConstant.imgMaeMuH5hj8qv2tx4Unsplash110x108,
      "isBookmarked": false,
    },
    {
      "title": "Shrimp Chicken Andouille Sausage Jambalaya",
      "time": "10 Mins",
      "rating": "3.0",
      "image": ImageConstant.imgMaeMuH5hj8qv2tx4Unsplash1,
      "isBookmarked": false,
    },
    {
      "title": "Barbecue Chicken Jollof Rice",
      "time": "10 Mins",
      "rating": "4.5",
      "image": ImageConstant.imgMaeMuH5hj8qv2tx4Unsplash2,
      "isBookmarked": true,
    },
    {
      "title": "Portuguese Piri Piri Chicken",
      "time": "10 Mins",
      "rating": "4.5",
      "image": ImageConstant.imgMaeMuH5hj8qv2tx4Unsplash3,
      "isBookmarked": false,
    },
  ];

  final List<Map<String, dynamic>> newRecipes = [
    {
      "title": "Steak with tomato sauce and bulgur rice.",
      "author": "By James Milner",
      "time": "20 mins",
      "authorImage": ImageConstant.imgUnsplashIj24uq1smwm,
      "dishImage": ImageConstant.imgMaeMuH5hj8qv2tx4Unsplash86x78,
      "rating": 4.0,
    },
    {
      "title": "Pilaf sweet with lamb-and-raisins",
      "author": "By Laura wilson",
      "time": "20 mins",
      "authorImage": ImageConstant.imgUnsplashIj24uq1smwm24x24,
      "dishImage": ImageConstant.imgMaeMuH5hj8qv2tx4Unsplash86x86,
      "rating": 4.0,
    },
    {
      "title": "Rice Pilaf, Broccoli and Chicken",
      "author": "By Lucas Moura",
      "time": "20 mins",
      "authorImage": ImageConstant.imgUnsplashIj24uq1smwm1,
      "dishImage": ImageConstant.imgMaeMuH5hj8qv2tx4Unsplash4,
      "rating": 5.0,
    },
    {
      "title": "Chicken meal with sauce",
      "author": "By Issabella Ethan",
      "time": "20 mins",
      "authorImage": ImageConstant.imgUnsplashIj24uq1smwm2,
      "dishImage": ImageConstant.imgMaeMuH5hj8qv2tx4Unsplash5,
      "rating": 5.0,
    },
    {
      "title":
      "Stir-fry chicken with broccoli in sweet and sour sauce and rice.",
      "author": "By Miquel Ferran",
      "time": "20 mins",
      "authorImage": ImageConstant.imgUnsplashIj24uq1smwm3,
      "dishImage": ImageConstant.imgMaeMuH5hj8qv2tx4Unsplash6,
      "rating": 5.0,
    },
  ];

  RecipeDiscoveryHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.white_A700,
      appBar: _buildAppBar(context),
      body: Column(
        children: [
          Expanded(
            child: Column(
              children: [
                _buildSearchSection(context),
                _buildCategoryTabs(context),
                Expanded(
                  child: _buildTabContent(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
      greetingText: "Hello Jega",
      subTitle: "What are you cooking today?",
      profileImagePath: ImageConstant.imgProfileAvatar,
      onProfileTap: () {
      },
    );
  }

  Widget _buildSearchSection(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(30.h, 28.h, 30.h, 0.h),
      child: Row(
        spacing: 20.h,
        children: [
          Expanded(
            child: CustomSearchView(
              controller: searchController,
              placeholder: "Search recipe",
              onChanged: (value) {
                // Handle search
              },
            ),
          ),
          CustomIconButton(
            iconPath: ImageConstant.imgButtonFilter,
            height: 40.h,
            width: 40.h,
            backgroundColor: appTheme.teal_600,
            onPressed: () {
              // Handle filter
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryTabs(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(30.h, 24.h, 0.h, 0.h),
      height: 40.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          bool isSelected = index == 0; // First tab is selected by default
          return Container(
            margin: EdgeInsets.only(right: 16.h),
            padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 6.h),
            decoration: BoxDecoration(
              color:
              isSelected ? Color(0xFF119475) : appTheme.transparentCustom,
              borderRadius: BorderRadius.circular(10.h),
            ),
            child: Text(
              categories[index],
              style: TextStyleHelper.instance.label11SemiBoldPoppins.copyWith(
                  color:
                  isSelected ? Color(0xFFFFFFFF) : appTheme.blue_gray_400),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTabContent(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 22.h),
      child: Column(
        spacing: 20.h,
        children: [
          _buildRecipesList(context),
          _buildNewRecipesSection(context),
        ],
      ),
    );
  }

  Widget _buildRecipesList(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 30.h),
      height: 230.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: recipeCards.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(right: 14.h),
            child: RecipeCardWidget(
              title: recipeCards[index]['title'],
              time: recipeCards[index]['time'],
              rating: recipeCards[index]['rating'],
              image: recipeCards[index]['image'],
              isBookmarked: recipeCards[index]['isBookmarked'],
              onTap: () {
                // Navigate to recipe detail screen when tapping on any recipe card
                Navigator.pushNamed(context, AppRoutes.recipeDetailScreen);
              },
              onBookmarkTap: () {
                // Handle bookmark tap
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildNewRecipesSection(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 30.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4.h,
        children: [
          Text(
            'New Recipes',
            style: TextStyleHelper.instance.title16SemiBoldPoppins
                .copyWith(color: appTheme.black_900),
          ),
          Container(

            height: 146.h,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: newRecipes.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.only(right: 14.h),
                  child: NewRecipeCardWidget(
                    title: newRecipes[index]['title'],
                    author: newRecipes[index]['author'],
                    time: newRecipes[index]['time'],
                    authorImage: newRecipes[index]['authorImage'],
                    dishImage: newRecipes[index]['dishImage'],
                    rating: newRecipes[index]['rating'],
                    onTap: () {

                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
