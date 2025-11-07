import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_image_view.dart';

class QuickFeatureButtonWidget extends StatelessWidget {
  final String title;
  final String iconPath;
  final VoidCallback? onTap;

  QuickFeatureButtonWidget({
    Key? key,
    required this.title,
    required this.iconPath,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: appTheme.teal_900,
          borderRadius: BorderRadius.circular(24.h),
        ),
        padding: EdgeInsets.symmetric(horizontal: 24.h, vertical: 8.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomImageView(
              imagePath: iconPath,
              height: 30.h,
              width: 30.h,
            ),
            SizedBox(height: 2.h),
            Text(
              title,
              style: TextStyleHelper.instance.body14RegularPoppins
                  .copyWith(color: appTheme.white_A700),
            ),
          ],
        ),
      ),
    );
  }
}
