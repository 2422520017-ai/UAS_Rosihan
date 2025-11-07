import 'package:flutter/material.dart';
import '../core/app_export.dart';

/// A helper class for managing text styles in the application
class TextStyleHelper {
  static TextStyleHelper? _instance;

  TextStyleHelper._();

  static TextStyleHelper get instance {
    _instance ??= TextStyleHelper._();
    return _instance!;
  }

  // Title Styles
  // Medium text styles for titles and subtitles

  TextStyle get title20RegularRoboto => TextStyle(
        fontSize: 20.fSize,
        fontWeight: FontWeight.w400,
        fontFamily: 'Roboto',
      );

  TextStyle get title20BoldPoppins => TextStyle(
        fontSize: 20.fSize,
        fontWeight: FontWeight.w700,
        fontFamily: 'Poppins',
        color: appTheme.black_900,
      );

  TextStyle get title18ExtraBoldPoppins => TextStyle(
        fontSize: 18.fSize,
        fontWeight: FontWeight.w800,
        fontFamily: 'Poppins',
        color: appTheme.white_A700,
      );

  TextStyle get title16BoldPoppins => TextStyle(
        fontSize: 16.fSize,
        fontWeight: FontWeight.w700,
        fontFamily: 'Poppins',
        color: appTheme.teal_900,
      );

  TextStyle get title16RegularPoppins => TextStyle(
        fontSize: 16.fSize,
        fontWeight: FontWeight.w400,
        fontFamily: 'Poppins',
        color: appTheme.black_900,
      );

  // Body Styles
  // Standard text styles for body content

  TextStyle get body15RegularPoppins => TextStyle(
        fontSize: 15.fSize,
        fontWeight: FontWeight.w400,
        fontFamily: 'Poppins',
        color: appTheme.color660000,
      );

  TextStyle get body14RegularPoppins => TextStyle(
        fontSize: 14.fSize,
        fontWeight: FontWeight.w400,
        fontFamily: 'Poppins',
      );

  TextStyle get body14MediumPoppins => TextStyle(
        fontSize: 14.fSize,
        fontWeight: FontWeight.w500,
        fontFamily: 'Poppins',
        color: appTheme.white_A700,
      );

  TextStyle get body14Poppins => TextStyle(
        fontSize: 14.fSize,
        fontFamily: 'Poppins',
      );

  TextStyle get body12RegularPoppins => TextStyle(
        fontSize: 12.fSize,
        fontWeight: FontWeight.w400,
        fontFamily: 'Poppins',
        color: appTheme.black_900,
      );

  // Other Styles
  // Miscellaneous text styles without specified font size

  TextStyle get bodyTextPoppins => TextStyle(
        fontFamily: 'Poppins',
      );
}
