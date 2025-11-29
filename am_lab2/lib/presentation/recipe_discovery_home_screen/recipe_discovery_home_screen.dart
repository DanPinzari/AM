import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:dan_s_application/domain/usecases/get_feed_usecase.dart';
import 'package:dan_s_application/data/repositories/feed_repository_impl.dart';
import 'package:dan_s_application/data/datasources/feed_remote_data_source.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_icon_button.dart';
import '../../widgets/custom_search_view.dart';
import './widgets/new_recipe_card_widget.dart';
import './widgets/recipe_card_widget.dart';
import 'recipe_controller.dart';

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

  final RecipeController controller = Get.put(
    RecipeController(
      GetFeedUseCase(
        FeedRepositoryImpl(
          FeedRemoteDataSourceImpl(
            http.Client(),
          ),
        ),
      ),
    ),
  );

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
          SizedBox(width: 20.h),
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
        children: [
          _buildRecipesList(context),
          SizedBox(height: 20.h),
          _buildNewRecipesSection(context),
        ],
      ),
    );
  }

  Widget _buildRecipesList(BuildContext context) {
    return Obx(() { //******** widget reactiv, asculta var reactive
      //obx actualizeaza automat textul pe ecran, fara setstate
      if (controller.isLoading.value) {
        return Center(child: CircularProgressIndicator());
      }
      return Container(
        margin: EdgeInsets.only(left: 30.h),
        height: 230.h,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: controller.recipes.length,   //*******
          itemBuilder: (context, index) {
            final recipe = controller.recipes[index];
            return Container(
              margin: EdgeInsets.only(right: 14.h),
              child: RecipeCardWidget(
                title: recipe.name,
                time: recipe.time,
                rating: recipe.rating.toString(),
                image: recipe.imageUrl,
                isBookmarked: recipe.isBookmarked ?? false,
                onTap: () {
                  // Navigate to recipe detail screen when tapping on any recipe card
                  Navigator.pushNamed(
                    context,
                    AppRoutes.recipeDetailScreen,
                    arguments: recipe.id,
                  );
                },
                onBookmarkTap: () {
                },
              ),
            );
          },
        ),
      );
    });
  }

  Widget _buildNewRecipesSection(BuildContext context) {
    return Obx(() {
      if (controller.newRecipes.isEmpty) return SizedBox.shrink();

      return Container(
        margin: EdgeInsets.only(left: 30.h, top: 24.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'New Recipes',
              style: TextStyleHelper.instance.title16SemiBoldPoppins
                  .copyWith(color: appTheme.black_900),
            ),
            SizedBox(height: 10.h),
            SizedBox(
              height: 150.h,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: controller.newRecipes.length,  //8888888
                itemBuilder: (context, index) {
                  final recipe = controller.newRecipes[index];
                  return Container(
                    margin: EdgeInsets.only(right: 14.h),
                    child: NewRecipeCardWidget(
                      title: recipe.name,
                      author: "Unknown", // API nu trimite autor pentru new_recipes
                      time: recipe.time,
                      rating: recipe.rating,
                      authorImage: recipe.imageUrl, // lipsesc date în API, deci punem ceva safe
                      dishImage: recipe.imageUrl,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      );
    });
  }
}
