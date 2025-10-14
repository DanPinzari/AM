import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomAppBar - A flexible and reusable AppBar component
 *
 * This component provides a customizable app bar that can handle various layouts
 * including greeting messages, profile sections, navigation controls, and action buttons.
 *
 * @param leading - Widget to display on the left side of the app bar
 * @param title - Main content widget in the center/left area
 * @param actions - List of widgets to display on the right side
 * @param greetingText - Primary greeting text (e.g., "Hello Jega")
 * @param subTitle - Secondary text below greeting (e.g., "What are you cooking today?")
 * @param profileImagePath - Path to user profile image
 * @param backgroundColor - Background color of the app bar
 * @param height - Custom height for the app bar
 * @param onProfileTap - Callback when profile image is tapped
 * @param leadingWidth - Custom width for leading widget
 * @param centerTitle - Whether to center the title
 */
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  CustomAppBar({
    Key? key,
    this.leading,
    this.title,
    this.actions,
    this.greetingText,
    this.subTitle,
    this.profileImagePath,
    this.backgroundColor,
    this.height,
    this.onProfileTap,
    this.leadingWidth,
    this.centerTitle,
  }) : super(key: key);

  final Widget? leading;
  final Widget? title;
  final List<Widget>? actions;
  final String? greetingText;
  final String? subTitle;
  final String? profileImagePath;
  final Color? backgroundColor;
  final double? height;
  final VoidCallback? onProfileTap;
  final double? leadingWidth;
  final bool? centerTitle;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? appTheme.whiteCustom,
      elevation: 0,
      leadingWidth: leadingWidth ?? 50.h,
      leading: leading,
      centerTitle: centerTitle ?? false,
      title: title ?? _buildDefaultTitle(context),
      actions: actions ?? _buildDefaultActions(context),
    );
  }

  Widget? _buildDefaultTitle(BuildContext context) {
    if (greetingText != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            greetingText!,
            style: TextStyleHelper.instance.title20SemiBoldPoppins
                .copyWith(height: 1.5),
          ),
          if (subTitle != null) ...[
            SizedBox(height: 4.h),
            Text(
              subTitle!,
              style: TextStyleHelper.instance.label11RegularPoppins
                  .copyWith(color: appTheme.gray_500, height: 1.55),
            ),
          ],
        ],
      );
    }
    return null;
  }

  List<Widget>? _buildDefaultActions(BuildContext context) {
    if (profileImagePath != null) {
      return [
        GestureDetector(
          onTap: onProfileTap,
          child: Container(
            margin: EdgeInsets.only(right: 30.h),
            child: CustomImageView(
              imagePath: profileImagePath!,
              height: 40.h,
              width: 40.h,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ];
    }
    return null;
  }

  @override
  Size get preferredSize => Size.fromHeight(height ?? 56.h);
}
