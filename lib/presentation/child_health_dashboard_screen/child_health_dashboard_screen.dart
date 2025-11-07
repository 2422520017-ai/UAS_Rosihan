import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_image_view.dart';
import './widgets/child_status_card_widget.dart';
import './widgets/history_item_widget.dart';
import './widgets/quick_feature_button_widget.dart';

class ChildHealthDashboardScreen extends StatelessWidget {
  ChildHealthDashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.white_A700,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopNavigationBar(
                context), // Modified: Added context parameter
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildWelcomeSection(),
                    _buildChildStatusCard(),
                    _buildQuickFeaturesSection(
                        context), // Modified: Added context parameter
                    _buildHistorySection(),
                  ],
                ),
              ),
            ),
            _buildBottomBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildTopNavigationBar(BuildContext context) {
    // Modified: Added context parameter
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: appTheme.white_A700,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24.h),
          topRight: Radius.circular(24.h),
        ),
        boxShadow: [
          BoxShadow(
            color: appTheme.color3F0000,
            blurRadius: 3,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(horizontal: 24.h, vertical: 8.h),
      child: Row(
        children: [
          CustomImageView(
            imagePath: ImageConstant.imgSearch,
            height: 34.h,
            width: 34.h,
          ),
          SizedBox(width: 6.h),
          Text(
            'Search',
            style: TextStyleHelper.instance.body12RegularPoppins,
          ),
          Spacer(),
          CustomImageView(
            imagePath: ImageConstant.imgAccountCircle,
            height: 24.h,
            width: 24.h,
          ),
          SizedBox(width: 3.h),
          Text(
            'Profile',
            style: TextStyleHelper.instance.body12RegularPoppins,
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeSection() {
    return Container(
      margin: EdgeInsets.only(top: 10.h, left: 16.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 12.h),
                  child: Text(
                    'Hello, Danu Subekti !',
                    style: TextStyleHelper.instance.title20BoldPoppins,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 12.h),
                  child: Text(
                    'Selamat datang di SehatAnak',
                    style: TextStyleHelper.instance.title16RegularPoppins,
                  ),
                ),
                SizedBox(height: 46.h),
                _buildStatusLabel(),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.only(bottom: 14.h),
            child: CustomImageView(
              imagePath: ImageConstant.img09d066cad1d3817,
              height: 130.h,
              width: 130.h,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusLabel() {
    return Container(
      width: 184.h,
      height: 20.h,
      child: Stack(
        children: [
          Positioned(
            left: 26.h,
            top: 0,
            child: Text(
              'STATUS ANAK TERAKHIR',
              style: TextStyleHelper.instance.body14RegularPoppins
                  .copyWith(color: appTheme.black_900),
            ),
          ),
          Positioned(
            left: 0,
            top: 0,
            child: CustomImageView(
              imagePath: ImageConstant.imgPngTransparent,
              height: 18.h,
              width: 30.h,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChildStatusCard() {
    return ChildStatusCardWidget(
      onTap: () {},
    );
  }

  Widget _buildQuickFeaturesSection(BuildContext context) {
    // Modified: Added context parameter
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.only(top: 34.h, left: 20.h),
          width: 114.h,
          height: 38.h,
          child: Stack(
            children: [
              Positioned(
                left: 31.h,
                top: 9.h,
                child: Text(
                  'FITUR CEPAT',
                  style: TextStyleHelper.instance.body14RegularPoppins
                      .copyWith(color: appTheme.black_900),
                ),
              ),
              Positioned(
                left: 0,
                top: 0,
                child: CustomImageView(
                  imagePath: ImageConstant.imgRoketRemovebgPreview,
                  height: 38.h,
                  width: 38.h,
                ),
              ),
            ],
          ),
        ),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 40.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              QuickFeatureButtonWidget(
                title: 'Input Data',
                iconPath: ImageConstant.imgInput1,
                onTap: () {
                  Navigator.of(context)
                      .pushNamed(AppRoutes.childDataInputScreen);
                },
              ),
              QuickFeatureButtonWidget(
                title: 'Hasil',
                iconPath: ImageConstant.imgHasil1,
                onTap: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHistorySection() {
    List<Map<String, dynamic>> historyData = [
      {
        'date': '02 Nov',
        'status': 'Normal',
        'iconPath': ImageConstant.imgPngClipartChe,
      },
      {
        'date': '01 Okt',
        'status': 'Normal',
        'iconPath': ImageConstant.imgPngClipartChe,
      },
      {
        'date': '03 Sep',
        'status': 'Warning',
        'iconPath': ImageConstant.imgImagesRemovebgPreview,
      },
      {
        'date': '06 Agu',
        'status': 'Normal',
        'iconPath': ImageConstant.imgPngClipartChe,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.only(top: 46.h, left: 24.h),
          width: 152.h,
          height: 30.h,
          child: Stack(
            children: [
              Positioned(
                left: 25.h,
                top: 6.h,
                child: Text(
                  'RIWAYAT TERAKHIR',
                  style: TextStyleHelper.instance.body14RegularPoppins
                      .copyWith(color: appTheme.black_900),
                ),
              ),
              Positioned(
                left: 0,
                top: 0,
                child: CustomImageView(
                  imagePath: ImageConstant.imgPngtreeCurricu,
                  height: 30.h,
                  width: 30.h,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 4.h),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 0),
          decoration: BoxDecoration(
            color: appTheme.teal_900,
            borderRadius: BorderRadius.circular(24.h),
          ),
          padding: EdgeInsets.all(16.h),
          child: Column(
            spacing: 8.h,
            children: historyData
                .map((data) => HistoryItemWidget(
                      date: data['date'],
                      status: data['status'],
                      iconPath: data['iconPath'],
                    ))
                .toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomBar() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: appTheme.white_A700,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24.h),
          topRight: Radius.circular(24.h),
        ),
        boxShadow: [
          BoxShadow(
            color: appTheme.color3F0000,
            blurRadius: 3,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(horizontal: 32.h, vertical: 10.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomImageView(
            imagePath: ImageConstant.imgHeart11889962,
            height: 40.h,
            width: 40.h,
          ),
          Spacer(),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'Satu',
                  style: TextStyleHelper.instance.title16BoldPoppins
                      .copyWith(fontStyle: FontStyle.italic),
                ),
                TextSpan(
                  text: 'Sehat',
                  style: TextStyleHelper.instance.title16BoldPoppins.copyWith(
                      color: appTheme.blue_700, fontStyle: FontStyle.italic),
                ),
              ],
            ),
          ),
          Spacer(),
          CustomImageView(
            imagePath: ImageConstant.imgCustomerService9816026,
            height: 40.h,
            width: 40.h,
          ),
        ],
      ),
    );
  }
}
