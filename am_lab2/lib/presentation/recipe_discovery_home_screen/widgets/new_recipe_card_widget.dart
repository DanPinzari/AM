import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_image_view.dart';

class NewRecipeCardWidget extends StatelessWidget {
  final String title;
  final String author;
  final String time;
  final String authorImage;
  final String dishImage;
  final double rating;
  final VoidCallback? onTap;

  NewRecipeCardWidget({
    Key? key,
    required this.title,
    required this.author,
    required this.time,
    required this.authorImage,
    required this.dishImage,
    required this.rating,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 250.h,
        height: 126.h,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Container(
              width: double.infinity,
              height: 110.h, // ⬅️ increased from 94.h
              margin: EdgeInsets.only(top: 32.h),
              decoration: BoxDecoration(
                color: appTheme.white_A700,
                borderRadius: BorderRadius.circular(10.h),
                boxShadow: [
                  BoxShadow(
                    color: appTheme.color190000,
                    blurRadius: 20.h,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              padding: EdgeInsets.symmetric(horizontal: 10.h, vertical: 10.h),
              child: Row(
                spacing: 6.h,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Flexible(
                    fit: FlexFit.loose,
                    child: SingleChildScrollView(
                      physics: const NeverScrollableScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: TextStyleHelper.instance.body14SemiBoldPoppins,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 6.h),
                          RatingBar.builder(
                            initialRating: rating,
                            minRating: 1,
                            direction: Axis.horizontal,
                            allowHalfRating: true,
                            itemCount: 5,
                            itemSize: 12.h,
                            itemBuilder: (context, _) => CustomImageView(
                              imagePath: ImageConstant.imgStar,
                              width: 12.h,
                              height: 12.h,
                            ),
                            onRatingUpdate: (rating) {},
                          ),
                          SizedBox(height: 6.h),
                          Row(
                            children: [
                              CustomImageView(
                                imagePath: authorImage,
                                width: 24.h,
                                height: 24.h,
                                radius: BorderRadius.circular(12.h),
                              ),
                              SizedBox(width: 8.h),
                              Text(
                                author,
                                style: TextStyleHelper.instance.label11RegularPoppins
                                    .copyWith(color: appTheme.gray_500),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      CustomImageView(
                        imagePath: ImageConstant.imgVuesaxOutlineTimer,
                        width: 16.h,
                        height: 16.h,
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        time,
                        style: TextStyleHelper.instance.label11RegularPoppins
                            .copyWith(color: appTheme.gray_500),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Positioned(
              top: 0,
              right: 10.h,
              child: CustomImageView(
                imagePath: dishImage,
                width: 86.h,
                height: 86.h,
                fit: BoxFit.cover,
                radius: BorderRadius.circular(43.h),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
