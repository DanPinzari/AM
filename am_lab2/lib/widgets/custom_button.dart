import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * A customizable button component that supports various styles, colors, and optional left icons.
 * Can be used for different button variants like rating buttons, action buttons, etc.
 *
 * @param buttonText - The text to display on the button
 * @param onPressed - Callback function when button is pressed
 * @param backgroundColor - Background color of the button
 * @param textColor - Color of the button text
 * @param leftIcon - Optional path to left icon/image
 * @param borderRadius - Border radius for button corners
 * @param fontSize - Font size of the button text
 * @param fontWeight - Font weight of the button text
 * @param padding - Internal padding of the button
 * @param margin - External margin around the button
 */
class CustomButton extends StatelessWidget {
  CustomButton({
    Key? key,
    required this.buttonText,
    this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.leftIcon,
    this.borderRadius,
    this.fontSize,
    this.fontWeight,
    this.padding,
    this.margin,
    this.width,
    this.height,
  }) : super(key: key);

  /// The text to display on the button
  final String buttonText;

  /// Callback function when button is pressed
  final VoidCallback? onPressed;

  /// Background color of the button
  final Color? backgroundColor;

  /// Color of the button text
  final Color? textColor;

  /// Optional path to left icon/image
  final String? leftIcon;

  /// Border radius for button corners
  final double? borderRadius;

  /// Font size of the button text
  final double? fontSize;

  /// Font weight of the button text
  final FontWeight? fontWeight;

  /// Internal padding of the button
  final EdgeInsetsGeometry? padding;

  /// External margin around the button
  final EdgeInsetsGeometry? margin;

  /// Width of the button
  final double? width;

  /// Height of the button
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      margin: margin ?? EdgeInsets.zero,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? Color(0xFF119475),
          padding: padding ??
              EdgeInsets.symmetric(
                horizontal: 16.h,
                vertical: 8.h,
              ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 8.h),
          ),
          elevation: 0,
          shadowColor: appTheme.transparentCustom,
        ),
        child: _buildButtonContent(),
      ),
    );
  }

  /// Builds the button content with optional left icon
  Widget _buildButtonContent() {
    if (leftIcon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomImageView(
            imagePath: leftIcon!,
            height: 8.h,
            width: 8.h,
          ),
          SizedBox(width: 4.h),
          Text(
            buttonText,
            style: TextStyleHelper.instance.bodyTextPoppins
                .copyWith(color: textColor ?? Color(0xFF000000)),
          ),
        ],
      );
    }

    return Text(
      buttonText,
      style: TextStyleHelper.instance.bodyTextPoppins
          .copyWith(color: textColor ?? Color(0xFFFFFFFF)),
    );
  }
}
