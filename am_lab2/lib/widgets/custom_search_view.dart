import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomSearchView - A flexible and reusable search input component
 *
 * Features:
 * - Customizable search icon with CustomImageView integration
 * - Configurable placeholder text and styling
 * - Built-in validation support for form integration
 * - Responsive design with SizeUtils
 * - Theming support with custom colors and borders
 * - Keyboard type optimization for search functionality
 *
 * @param controller TextEditingController for managing input state
 * @param placeholder String for hint text display
 * @param prefixIconPath String path for search icon asset
 * @param fillColor Color for background fill
 * @param borderColor Color for border styling
 * @param hintTextColor Color for placeholder text
 * @param textColor Color for input text
 * @param borderRadius Double for corner rounding
 * @param validator Function for input validation
 * @param onChanged Function triggered on text changes
 * @param onSubmitted Function triggered on search submission
 */
class CustomSearchView extends StatelessWidget {
  CustomSearchView({
    Key? key,
    this.controller,
    this.placeholder,
    this.prefixIconPath,
    this.fillColor,
    this.borderColor,
    this.hintTextColor,
    this.textColor,
    this.borderRadius,
    this.validator,
    this.onChanged,
    this.onSubmitted,
  }) : super(key: key);

  /// Controller for managing the search input text
  final TextEditingController? controller;

  /// Placeholder text displayed when input is empty
  final String? placeholder;

  /// Path to the prefix icon (search icon)
  final String? prefixIconPath;

  /// Background fill color for the search field
  final Color? fillColor;

  /// Border color for the search field outline
  final Color? borderColor;

  /// Color for the hint/placeholder text
  final Color? hintTextColor;

  /// Color for the input text
  final Color? textColor;

  /// Border radius for rounded corners
  final double? borderRadius;

  /// Validation function for form integration
  final String? Function(String?)? validator;

  /// Callback function triggered when text changes
  final Function(String)? onChanged;

  /// Callback function triggered when search is submitted
  final Function(String)? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      style: TextStyleHelper.instance.label11RegularPoppins
          .copyWith(color: textColor ?? Color(0xFF000000)),
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.search,
      validator: validator,
      onChanged: onChanged,
      onFieldSubmitted: onSubmitted,
      decoration: InputDecoration(
        hintText: placeholder ?? "Search recipe",
        hintStyle: TextStyleHelper.instance.label11RegularPoppins
            .copyWith(color: hintTextColor ?? Color(0xFFD9D9D9)),
        prefixIcon: prefixIconPath != null
            ? Padding(
          padding: EdgeInsets.all(10.h),
          child: CustomImageView(
            imagePath: prefixIconPath ??
                ImageConstant.imgVuesaxOutlineSearchnormal,
            height: 18.h,
            width: 18.h,
          ),
        )
            : null,
        filled: true,
        fillColor: fillColor ?? Color(0xFFFFFFFF),
        contentPadding: EdgeInsets.only(
          top: 10.h,
          right: 12.h,
          bottom: 10.h,
          left: prefixIconPath != null ? 4.h : 28.h,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 10.h),
          borderSide: BorderSide(
            color: borderColor ?? Color(0xFFD9D9D9),
            width: 1.h,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 10.h),
          borderSide: BorderSide(
            color: borderColor ?? Color(0xFFD9D9D9),
            width: 1.h,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 10.h),
          borderSide: BorderSide(
            color: borderColor ?? Color(0xFFD9D9D9),
            width: 1.h,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 10.h),
          borderSide: BorderSide(
            color: appTheme.redCustom,
            width: 1.h,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 10.h),
          borderSide: BorderSide(
            color: appTheme.redCustom,
            width: 1.h,
          ),
        ),
      ),
    );
  }
}
