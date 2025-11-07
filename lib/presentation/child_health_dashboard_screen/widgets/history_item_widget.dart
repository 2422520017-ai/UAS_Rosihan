import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_image_view.dart';

class HistoryItemWidget extends StatelessWidget {
  final String date;
  final String status;
  final String iconPath;

  HistoryItemWidget({
    Key? key,
    required this.date,
    required this.status,
    required this.iconPath,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          '$date   ',
          style: TextStyleHelper.instance.body14MediumPoppins,
        ),
        Text(
          ':',
          style: TextStyleHelper.instance.body14RegularPoppins
              .copyWith(color: appTheme.white_A700),
        ),
        SizedBox(width: 12.h),
        Text(
          status,
          style: TextStyleHelper.instance.body14MediumPoppins,
        ),
        SizedBox(width: status == 'Warning' ? 6.h : 16.h),
        CustomImageView(
          imagePath: iconPath,
          height: status == 'Warning' ? 20.h : 16.h,
          width: 20.h,
        ),
      ],
    );
  }
}
