import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_image_view.dart';

class IngredientItemWidget extends StatelessWidget {
  final Map<String, dynamic> ingredientData;

  IngredientItemWidget({
    Key? key,
    required this.ingredientData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.h),
      decoration: BoxDecoration(
        color: appTheme.color7FD9D9,
        borderRadius: BorderRadius.circular(12.h),
      ),
      child: Row(
        children: [
          Container(
            height: 52.h,
            width: 52.h,
            decoration: BoxDecoration(
              color: appTheme.white_A700,
              borderRadius: BorderRadius.circular(10.h),
            ),
            child: Center(
              child: CustomImageView(
                imagePath: ingredientData['image'],
                height: 40.h,
                width: 40.h,
                radius: BorderRadius.circular(10.h),
              ),
            ),
          ),
          SizedBox(width: 16.h),
          Expanded(
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: EdgeInsets.only(bottom: 10.h),
                child: Text(
                  ingredientData['name'],
                  style: TextStyleHelper.instance.title16SemiBoldPoppins,
                ),
              ),
            ),
          ),
          Text(
            ingredientData['weight'],
            style: TextStyleHelper.instance.body14RegularPoppins,
          ),
        ],
      ),
    );
  }
}
