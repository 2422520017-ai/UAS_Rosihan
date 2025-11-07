import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomInputDataAppBar - A customizable app bar component with rounded top corners,
 * back button text, center icon, and title text in a horizontal layout.
 * 
 * @param backText - Text displayed as back button (default: "Back")
 * @param title - Main title text displayed after the icon (default: "Input Data")
 * @param iconPath - Path to the center icon image
 * @param onBackPressed - Callback function when back area is tapped
 * @param backgroundColor - Background color of the app bar (default: white)
 * @param textColor - Color of the text elements (default: black)
 * @param height - Height of the app bar (default: 62)
 */
class CustomInputDataAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const CustomInputDataAppBar({
    Key? key,
    this.backText,
    this.title,
    this.iconPath,
    this.onBackPressed,
    this.backgroundColor,
    this.textColor,
    this.height,
  }) : super(key: key);

  /// Text displayed as back button
  final String? backText;

  /// Main title text displayed after the icon
  final String? title;

  /// Path to the center icon image
  final String? iconPath;

  /// Callback function when back area is tapped
  final VoidCallback? onBackPressed;

  /// Background color of the app bar
  final Color? backgroundColor;

  /// Color of the text elements
  final Color? textColor;

  /// Height of the app bar
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: (height ?? 62).h,
      decoration: BoxDecoration(
        color: backgroundColor ?? appTheme.whiteCustom,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24.h),
          topRight: Radius.circular(24.h),
        ),
        boxShadow: [
          BoxShadow(
            color: appTheme.color3F0000,
            offset: Offset(0, 4),
            blurRadius: 3,
          ),
        ],
      ),
      child: AppBar(
        backgroundColor: appTheme.transparentCustom,
        elevation: 0,
        automaticallyImplyLeading: false,
        flexibleSpace: Padding(
          padding: EdgeInsets.fromLTRB(54.h, 16.h, 54.h, 16.h),
          child: Row(
            children: [
              if (backText != null) ...[
                GestureDetector(
                  onTap: onBackPressed,
                  child: Text(
                    backText!,
                    style: TextStyleHelper.instance.body14RegularPoppins
                        .copyWith(
                            color: textColor ?? appTheme.blackCustom,
                            height: 1.5),
                  ),
                ),
                SizedBox(width: 80.h),
              ],
              if (iconPath != null) ...[
                CustomImageView(
                  imagePath: iconPath!,
                  height: 30.h,
                  width: 30.h,
                ),
                SizedBox(width: 2.h),
              ],
              if (title != null)
                Flexible(
                  child: Text(
                    title!,
                    style: TextStyleHelper.instance.body14RegularPoppins
                        .copyWith(
                            color: textColor ?? appTheme.blackCustom,
                            height: 1.5),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight((height ?? 62).h);
}
