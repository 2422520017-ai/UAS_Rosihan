import 'package:flutter/material.dart';

import '../core/app_export.dart';

/// Custom button widget that provides flexible styling options
///
/// This widget creates a customizable button with support for:
/// - Custom text and styling
/// - Background colors and gradients
/// - Border radius customization
/// - Responsive padding and margins
/// - Full width or custom width options
/// - OnTap callback functionality
class CustomButton extends StatelessWidget {
  /// Creates a custom button widget
  ///
  /// [onTap] - Callback function when button is pressed
  /// [text] - Button text content
  /// [backgroundColor] - Background color of the button
  /// [textColor] - Color of the button text
  /// [fontSize] - Font size of the button text
  /// [fontWeight] - Font weight of the button text
  /// [borderRadius] - Border radius of the button
  /// [padding] - Internal padding of the button
  /// [margin] - External margin around the button
  /// [width] - Width of the button (null for full width)
  /// [height] - Height of the button
  /// [isFullWidth] - Whether button should take full width
  const CustomButton({
    Key? key,
    this.onTap,
    this.text,
    this.backgroundColor,
    this.textColor,
    this.fontSize,
    this.fontWeight,
    this.borderRadius,
    this.padding,
    this.margin,
    this.width,
    this.height,
    this.isFullWidth,
  }) : super(key: key);

  /// Callback function triggered when button is tapped
  final VoidCallback? onTap;

  /// Text content displayed on the button
  final String? text;

  /// Background color of the button
  final Color? backgroundColor;

  /// Color of the button text
  final Color? textColor;

  /// Font size of the button text
  final double? fontSize;

  /// Font weight of the button text
  final FontWeight? fontWeight;

  /// Border radius of the button corners
  final double? borderRadius;

  /// Internal padding of the button content
  final EdgeInsets? padding;

  /// External margin around the button
  final EdgeInsets? margin;

  /// Width of the button
  final double? width;

  /// Height of the button
  final double? height;

  /// Whether the button should take full available width
  final bool? isFullWidth;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: (isFullWidth ?? true) ? double.infinity : width,
      height: height ?? 50.h,
      margin: margin ??
          EdgeInsets.only(
            top: 40.h,
            left: 20.h,
            right: 20.h,
          ),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? Color(0xFFD9D9D9),
          padding: padding ??
              EdgeInsets.symmetric(
                horizontal: 30.h,
                vertical: 4.h,
              ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 10.h),
          ),
          elevation: 0,
        ),
        child: Text(
          text ?? "Button",
          style: TextStyleHelper.instance.bodyTextPoppins
              .copyWith(color: textColor ?? Color(0xFF000000), height: 1.47),
        ),
      ),
    );
  }
}
