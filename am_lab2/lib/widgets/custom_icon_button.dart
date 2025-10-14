import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomIconButton - A flexible icon button widget with customizable styling
 *
 * Features:
 * - Supports SVG and PNG icons through CustomImageView
 * - Configurable background color, border radius, and padding
 * - Flexible sizing with responsive design support
 * - Material Design ripple effects
 * - Optional onPressed callback handling
 *
 * @param iconPath - Path to the icon asset (SVG/PNG)
 * @param onPressed - Callback function when button is pressed
 * @param height - Button height (defaults to 40.h)
 * @param width - Button width (defaults to 40.h)
 * @param padding - Internal padding (defaults to 10.h all sides)
 * @param backgroundColor - Background color (defaults to primary color)
 * @param borderRadius - Corner radius (defaults to 10.h)
 * @param iconColor - Icon color for PNG icons
 * @param iconSize - Size of the icon inside the button
 */
class CustomIconButton extends StatelessWidget {
  CustomIconButton({
    Key? key,
    this.iconPath,
    this.onPressed,
    this.height,
    this.width,
    this.padding,
    this.backgroundColor,
    this.borderRadius,
    this.iconColor,
    this.iconSize,
  }) : super(key: key);

  /// Path to the icon asset (SVG or PNG)
  final String? iconPath;

  /// Callback function when button is pressed
  final VoidCallback? onPressed;

  /// Height of the button
  final double? height;

  /// Width of the button
  final double? width;

  /// Internal padding of the button
  final EdgeInsetsGeometry? padding;

  /// Background color of the button
  final Color? backgroundColor;

  /// Border radius of the button
  final double? borderRadius;

  /// Color of the icon (for PNG icons)
  final Color? iconColor;

  /// Size of the icon inside the button
  final double? iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 40.h,
      width: width ?? 40.h,
      decoration: BoxDecoration(
        color: backgroundColor ?? Color(0xFF119475),
        borderRadius: BorderRadius.circular(borderRadius ?? 10.h),
      ),
      child: IconButton(
        onPressed: onPressed,
        padding: padding ?? EdgeInsets.all(10.h),
        icon: CustomImageView(
          imagePath: iconPath ?? '',
          height: iconSize ?? (height != null ? height! * 0.6 : 24.h),
          width: iconSize ?? (width != null ? width! * 0.6 : 24.h),
          color: iconColor,
        ),
        splashRadius: (height ?? 40.h) / 2,
      ),
    );
  }
}
