import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_icon_button.dart';
import '../../widgets/custom_image_view.dart';
import './widgets/ingredient_item_widget.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

// Domain usecase
import 'package:dan_s_application/domain/usecases/get_recipe_details_usecase.dart';

// Domain entities (optional here, but useful)
import 'package:dan_s_application/domain/entities/recipe_details.dart';

// Data layer repository & datasource
import 'package:dan_s_application/data/repositories/feed_repository_impl.dart';
import 'package:dan_s_application/data/datasources/feed_remote_data_source.dart';

// Controller
import 'package:dan_s_application/presentation/recipe_detail_screen/recipe_details_controller.dart';

class RecipeDetailScreen extends StatelessWidget {
  final int id;

  RecipeDetailScreen({Key? key, required this.id}) : super(key: key);

  final List<Map<String, dynamic>> ingredientsList = [
    {
      "name": "Tomatos",
      "weight": "500g",
      "image": ImageConstant.imgRectangle650,
    },
    {
      "name": "Cabbage",
      "weight": "300g",
      "image": ImageConstant.imgRectangle65040x40,
    },
    {
      "name": "Taco",
      "weight": "300g",
      "image": ImageConstant.imgRectangle6501,
    },
    {
      "name": "Slice Bread",
      "weight": "300g",
      "image": ImageConstant.imgRectangle6502,
    },
    {
      "name": "Green onion",
      "weight": "300g",
      "image": ImageConstant.imgRectangle6503,
    },
    {
      "name": "Omelette",
      "weight": "300g",
      "image": ImageConstant.imgRectangle6504,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(

      RecipeDetailsController(
        GetRecipeDetailsUseCase(
          FeedRepositoryImpl(
            FeedRemoteDataSourceImpl(http.Client()),
          ),
        ),
      ),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.loadDetails(id);
    });
    return Scaffold(
      backgroundColor: appTheme.white_A700,
      appBar: CustomAppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            size: 20,
            color: Colors.black,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.more_vert,
              size: 24,
              color: Colors.black,
            ),
            onPressed: () {},
          ),
        ],
        backgroundColor: appTheme.whiteCustom,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildRecipeImageSection(context),
            _buildChefInfoSection(context),
            _buildTabSection(context),
            _buildIngredientsContent(context),
          ],
        ),
      ),
    );
  }


  Widget _buildRecipeImageSection(BuildContext context) {
    final controller = Get.find<RecipeDetailsController>();

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 30.h),
      child: Column(
        spacing: 8.h,
        children: [
          Container(
            width: double.infinity,
            height: 150.h,
            child: Stack(
              alignment: Alignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10.h),
                  child: Image.network(
                    controller.details?.imageUrl ?? '',
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey.shade300,
                        child: Center(child: Icon(Icons.broken_image, size: 40)),
                      );
                    },
                  ),
                ),
                Container(
                  width: double.infinity,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.h),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,                // top transpar
                        Colors.black.withOpacity(0.70),     // bottm soft fade )
                      ],
                    ),
                  ),
                  padding: EdgeInsets.all(10.h),
                  child: Column(
                    spacing: 60.h,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: Container(
                          margin: EdgeInsets.only(right: 8.h, top: 8.h),
                          padding: EdgeInsets.symmetric(horizontal: 8.h, vertical: 4.h),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFE6A1), // yellow background
                            borderRadius: BorderRadius.circular(16.h),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.orange,
                                size: 14,
                              ),
                              SizedBox(width: 4.h),
                              Text(
                                (controller.details?.rating ?? 0).toString(),
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12.fSize,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Spacer(),
                          CustomImageView(
                            imagePath:
                            ImageConstant.imgVuesaxOutlineTimerBlueGray100,
                            height: 16.h,
                            width: 16.h,
                          ),
                          SizedBox(width: 6.h),
                          Text(
                            controller.details?.cookTime ?? '',
                            style: TextStyleHelper
                                .instance.label11RegularPoppins
                                .copyWith(color: appTheme.blue_gray_100),
                          ),
                          SizedBox(width: 12.h),
                          CustomIconButton(
                            iconPath: ImageConstant.imgBookmark,
                            height: 24.h,
                            width: 24.h,
                            backgroundColor: appTheme.whiteCustom,
                            borderRadius: 12.h,
                            padding: EdgeInsets.all(4.h),
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 4.h),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    controller.details?.title ?? '',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyleHelper.instance.body14SemiBoldPoppins
                        .copyWith(color: appTheme.black_900),
                  ),
                ),
                SizedBox(width: 8),
                Text(
                  "(${controller.details?.reviews ?? ''})",
                  overflow: TextOverflow.ellipsis,
                  style: TextStyleHelper.instance.body14RegularPoppins,
                ),
              ],
            )
          ),
        ],
      ),
    );
  }

  Widget _buildChefInfoSection(BuildContext context) {
    final controller = Get.find<RecipeDetailsController>();

    return Container(
      margin: EdgeInsets.fromLTRB(30.h, 10.h, 30.h, 0),
      child: Row(
        spacing: 10.h,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20.h),
            child: Image.network(
              controller.details?.chefImage ?? '',
              height: 40.h,
              width: 40.h,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 40.h,
                  width: 40.h,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(20.h),
                  ),
                  child: Icon(Icons.person, color: Colors.white),
                );
              },
            ),
          ),
          Expanded(
            child: Column(
              spacing: 2.h,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  controller.details?.chefName ?? '',
                  style: TextStyleHelper.instance.body14SemiBoldPoppins
                      .copyWith(color: appTheme.gray_900),
                ),
                Row(
                  children: [
                    CustomImageView(
                      imagePath: ImageConstant.imgVuesaxBoldLocation,
                      height: 16.h,
                      width: 16.h,
                    ),
                    SizedBox(width: 2.h),
                    Text(
                      controller.details?.chefLocation ?? '',
                      style: TextStyleHelper.instance.label11RegularPoppins
                          .copyWith(color: appTheme.gray_500),
                    ),
                  ],
                ),
              ],
            ),
          ),
          CustomButton(
            buttonText: 'Follow',
            backgroundColor: appTheme.teal_600,
            textColor: appTheme.white_A700,
            borderRadius: 10.h,
            fontSize: 11.fSize,
            fontWeight: FontWeight.w600,
            padding: EdgeInsets.symmetric(horizontal: 24.h, vertical: 10.h),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildTabSection(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 8.h),
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(60.h, 12.h, 0, 12.h),
      decoration: BoxDecoration(
        color: appTheme.white_A700,
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 8.h),
            decoration: BoxDecoration(
              color: appTheme.teal_600,
              borderRadius: BorderRadius.circular(20.h),
            ),
            child: Text(
              "Ingrident",
              style: TextStyleHelper.instance.label11SemiBoldPoppins
                  .copyWith(color: appTheme.white_A700),
            ),
          ),
          SizedBox(width: 50.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 8.h),
            child: Text(
              "Procedure",
              style: TextStyleHelper.instance.label11SemiBoldPoppins
                  .copyWith(color: appTheme.blue_gray_400),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIngredientsContent(BuildContext context) {
    final controller = Get.find<RecipeDetailsController>();

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 30.h),
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.only(top: 24.h),
            child: Column(
              spacing: 24.h,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.local_dining,
                      size: 16.h,
                      color: appTheme.gray_500,
                    ),
                    SizedBox(width: 6.h),
                    Text(
                      controller.details?.servingServes ?? '',
                      style: TextStyleHelper.instance.label11RegularPoppins
                          .copyWith(color: appTheme.gray_500),
                    ),
                    Spacer(),
                    Text(
                      "${controller.details?.servingTotalItems ?? ''} Items",
                      style: TextStyleHelper.instance.label11RegularPoppins
                          .copyWith(color: appTheme.gray_500),
                    ),
                  ],
                ),
                ListView.separated(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: controller.details?.ingredients.length ?? 0,
                  separatorBuilder: (context, index) => SizedBox(height: 10.h),
                  itemBuilder: (context, index) {
                    final ingredient = controller.details!.ingredients[index];

                    return IngredientItemWidget(
                      ingredientData: {
                        "name": ingredient.name,
                        "weight": ingredient.quantity,
                        "image": ingredient.iconUrl,
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
