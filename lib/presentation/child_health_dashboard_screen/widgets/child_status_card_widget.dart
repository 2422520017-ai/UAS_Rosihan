import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_image_view.dart';

class ChildStatusCardWidget extends StatelessWidget {
  final VoidCallback? onTap;

  ChildStatusCardWidget({
    Key? key,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(top: 12.h),
        decoration: BoxDecoration(
          color: appTheme.teal_900,
          borderRadius: BorderRadius.circular(24.h),
        ),
        padding: EdgeInsets.all(10.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildChildHeader(),
            SizedBox(height: 14.h),
            _buildChildDetails(),
          ],
        ),
      ),
    );
  }

  Widget _buildChildHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 160.h,
          height: 54.h,
          child: Stack(
            children: [
              Positioned(
                left: 35.h,
                top: 8.h,
                child: Text(
                  'Dimas Aji',
                  style: TextStyleHelper.instance.body14RegularPoppins
                      .copyWith(color: appTheme.white_A700),
                ),
              ),
              Positioned(
                left: 0,
                bottom: 0,
                right: 0,
                child: Row(
                  children: [
                    Spacer(),
                    Text(
                      'Status   ',
                      style: TextStyleHelper.instance.body14MediumPoppins,
                    ),
                    Text(
                      ':',
                      style: TextStyleHelper.instance.body14RegularPoppins
                          .copyWith(color: appTheme.white_A700),
                    ),
                    SizedBox(width: 12.h),
                    Text(
                      'Normal',
                      style: TextStyleHelper.instance.body14MediumPoppins,
                    ),
                  ],
                ),
              ),
              Positioned(
                right: 24.h,
                top: 9.h,
                child: Text(
                  '-',
                  style: TextStyleHelper.instance.body14RegularPoppins
                      .copyWith(color: appTheme.white_A700),
                ),
              ),
              Positioned(
                left: 0,
                top: 0,
                child: CustomImageView(
                  imagePath: ImageConstant.imgBabyFaceIcon,
                  height: 38.h,
                  width: 38.h,
                ),
              ),
              Positioned(
                left: 9.h,
                bottom: 0,
                child: CustomImageView(
                  imagePath: ImageConstant.imgLovepikCom450044352Vector,
                  height: 20.h,
                  width: 20.h,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 4.h),
        Padding(
          padding: EdgeInsets.only(top: 6.h),
          child: Text(
            '8 Bulan',
            style: TextStyleHelper.instance.body14RegularPoppins
                .copyWith(color: appTheme.white_A700),
          ),
        ),
      ],
    );
  }

  Widget _buildChildDetails() {
    return Container(
      margin: EdgeInsets.only(left: 8.h, right: 208.h, bottom: 6.h),
      child: Column(
        spacing: 4.h,
        children: [
          _buildDetailRow(
            iconPath: ImageConstant.imgCalendar1,
            label: 'Update ',
            value: '02 Nov 2025',
          ),
          _buildDetailRow(
            iconPath: ImageConstant.imgPngtreeVector,
            label: 'Tinggi',
            value: '85 cm',
            percentage: '(75%)',
          ),
          _buildDetailRow(
            iconPath: ImageConstant.imgLovepikScaleT,
            label: 'Berat',
            value: '12 kg',
            percentage: '(70%)',
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow({
    required String iconPath,
    required String label,
    required String value,
    String? percentage,
  }) {
    return Row(
      children: [
        CustomImageView(
          imagePath: iconPath,
          height: 20.h,
          width: 20.h,
        ),
        SizedBox(width: 6.h),
        Text(
          label,
          style: TextStyleHelper.instance.body14MediumPoppins,
        ),
        SizedBox(
            width: label == 'Update ' ? 0 : (label == 'Tinggi' ? 14.h : 18.h)),
        Text(
          ':',
          style: TextStyleHelper.instance.body14RegularPoppins
              .copyWith(color: appTheme.white_A700),
        ),
        SizedBox(width: 12.h),
        Text(
          value,
          style: TextStyleHelper.instance.body14Poppins
              .copyWith(color: appTheme.white_A700),
        ),
        if (percentage != null) ...[
          SizedBox(width: label == 'Tinggi' ? 4.h : 8.h),
          Text(
            percentage,
            style: TextStyleHelper.instance.body14MediumPoppins,
          ),
        ],
      ],
    );
  }
}
