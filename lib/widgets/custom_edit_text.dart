import 'package:flutter/material.dart';

import '../core/app_export.dart';

/**
 * CustomEditText - A reusable text input field component with form validation support
 * 
 * This component provides a consistent text input field with customizable properties
 * including hint text, validation, keyboard types, and special handling for date fields.
 * All styling follows the design system with consistent background color, border radius,
 * and text styling across different input types.
 * 
 * @param hintText - Placeholder text displayed in the input field
 * @param controller - TextEditingController to manage the input text
 * @param validator - Function to validate the input text for form validation
 * @param keyboardType - Type of keyboard to display for input
 * @param onTap - Callback function triggered when the field is tapped (useful for date pickers)
 * @param enabled - Whether the text field is enabled for user interaction
 */
class CustomEditText extends StatelessWidget {
  CustomEditText({
    Key? key,
    this.hintText,
    this.controller,
    this.validator,
    this.keyboardType,
    this.onTap,
    this.enabled,
  }) : super(key: key);

  /// Placeholder text displayed in the input field
  final String? hintText;

  /// TextEditingController to manage the input text
  final TextEditingController? controller;

  /// Function to validate the input text for form validation
  final String? Function(String?)? validator;

  /// Type of keyboard to display for input
  final TextInputType? keyboardType;

  /// Callback function triggered when the field is tapped (useful for date pickers)
  final VoidCallback? onTap;

  /// Whether the text field is enabled for user interaction
  final bool? enabled;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType ?? TextInputType.text,
      onTap: onTap,
      enabled: enabled ?? true,
      style: TextStyleHelper.instance.body15RegularPoppins,
      decoration: InputDecoration(
        hintText: hintText ?? '',
        hintStyle: TextStyleHelper.instance.body15RegularPoppins,
        filled: true,
        fillColor: appTheme.blue_gray_100,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 26.h,
          vertical: 6.h,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.h),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.h),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.h),
          borderSide: BorderSide.none,
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.h),
          borderSide: BorderSide(
            color: appTheme.redCustom,
            width: 1.h,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.h),
          borderSide: BorderSide(
            color: appTheme.redCustom,
            width: 1.h,
          ),
        ),
      ),
    );
  }
}
