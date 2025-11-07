import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_edit_text.dart';
import '../../widgets/custom_image_view.dart';

class ChildDataInputScreen extends StatelessWidget {
  ChildDataInputScreen({Key? key}) : super(key: key);

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController birthDateController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController measurementDateController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.white_A700,
      body: Column(
        children: [
          _buildAppBar(context),
          Expanded(
            child: SingleChildScrollView(
              child: _buildMainContent(context),
            ),
          ),
          _buildBottomBar(context),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 62.h,
      decoration: BoxDecoration(
        color: appTheme.white_A700,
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
      padding: EdgeInsets.symmetric(horizontal: 54.h, vertical: 16.h),
      child: GestureDetector(
        onTap: () => _onBackPressed(context),
        child: Row(
          children: [
            Text(
              'Back',
              style: TextStyleHelper.instance.body14RegularPoppins
                  .copyWith(color: appTheme.black_900),
            ),
            SizedBox(width: 80.h),
            CustomImageView(
              imagePath: ImageConstant.imgInput1,
              height: 30.h,
              width: 30.h,
            ),
            SizedBox(width: 2.h),
            Text(
              'Input Data',
              style: TextStyleHelper.instance.body14RegularPoppins
                  .copyWith(color: appTheme.black_900),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMainContent(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(top: 84.h),
      decoration: BoxDecoration(
        color: appTheme.teal_900,
        borderRadius: BorderRadius.circular(24.h),
      ),
      padding: EdgeInsets.fromLTRB(12.h, 24.h, 12.h, 0),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDataAnakSection(context),
            SizedBox(height: 28.h),
            _buildDataPertumbuhanSection(context),
            SizedBox(height: 38.h),
            _buildUsiaAnakSection(context),
            SizedBox(height: 34.h),
            _buildTanggalPenimbanganSection(context),
            SizedBox(height: 40.h),
            _buildAnalysisButton(context),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }

  Widget _buildDataAnakSection(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 4.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 6.h,
        children: [
          Row(
            children: [
              CustomImageView(
                imagePath: ImageConstant.imgBabyFaceIcon,
                height: 40.h,
                width: 40.h,
              ),
              SizedBox(width: 11.h),
              Padding(
                padding: EdgeInsets.only(bottom: 2.h),
                child: Text(
                  'DATA ANAK',
                  style: TextStyleHelper.instance.title18ExtraBoldPoppins,
                ),
              ),
            ],
          ),
          Container(
            margin: EdgeInsets.only(left: 8.h),
            width: MediaQuery.of(context).size.width * 0.9,
            child: CustomEditText(
              hintText: 'Masukkan Nama Anak',
              controller: nameController,
              validator: _validateName,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDataPertumbuhanSection(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 34.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomImageView(
                imagePath: ImageConstant.imgPngtreeWeight,
                height: 40.h,
                width: 40.h,
              ),
              SizedBox(width: 10.h),
              Padding(
                padding: EdgeInsets.only(bottom: 2.h),
                child: Text(
                  'DATA PERTUMBUHAN',
                  style: TextStyleHelper.instance.title18ExtraBoldPoppins,
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Container(
            margin: EdgeInsets.only(left: 8.h),
            child: CustomEditText(
              hintText: 'Tinggi Badan',
              controller: heightController,
              keyboardType: TextInputType.number,
              validator: _validateHeight,
            ),
          ),
          SizedBox(height: 22.h),
          Container(
            margin: EdgeInsets.only(left: 8.h),
            child: CustomEditText(
              hintText: 'Berat Badan',
              controller: weightController,
              keyboardType: TextInputType.number,
              validator: _validateWeight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUsiaAnakSection(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomImageView(
                imagePath: ImageConstant.img6994d2e47c696f7,
                height: 40.h,
                width: 40.h,
              ),
              SizedBox(width: 18.h),
              Text(
                'USIA ANAK',
                style: TextStyleHelper.instance.title18ExtraBoldPoppins,
              ),
            ],
          ),
          SizedBox(height: 22.h),
          Container(
            margin: EdgeInsets.only(left: 12.h, right: 30.h),
            child: CustomEditText(
              hintText: 'Tanggal Lahir',
              controller: birthDateController,
              keyboardType: TextInputType.datetime,
              onTap: () => _selectBirthDate(context),
              validator: _validateBirthDate,
            ),
          ),
          SizedBox(height: 22.h),
          Container(
            margin: EdgeInsets.only(left: 12.h, right: 30.h),
            child: CustomEditText(
              hintText: 'Usia Anak',
              controller: ageController,
              validator: _validateAge,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTanggalPenimbanganSection(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                margin: EdgeInsets.only(bottom: 2.h),
                child: CustomImageView(
                  imagePath: ImageConstant.imgCalendar1,
                  height: 30.h,
                  width: 30.h,
                ),
              ),
              SizedBox(width: 2.h),
              Text(
                'TANGGAL PENIMBANGAN',
                style: TextStyleHelper.instance.title18ExtraBoldPoppins,
              ),
            ],
          ),
          SizedBox(height: 18.h),
          Container(
            margin: EdgeInsets.only(left: 12.h, right: 30.h),
            child: CustomEditText(
              hintText: 'Tanggal Penimbangan',
              controller: measurementDateController,
              keyboardType: TextInputType.datetime,
              onTap: () => _selectMeasurementDate(context),
              validator: _validateMeasurementDate,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalysisButton(BuildContext context) {
    return CustomButton(
      text: 'Analisis Data Sekarang',
      margin: EdgeInsets.symmetric(horizontal: 20.h),
      onTap: () => _onAnalysisPressed(context),
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 62.h,
      decoration: BoxDecoration(
        color: appTheme.white_A700,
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
      padding: EdgeInsets.symmetric(horizontal: 32.h, vertical: 10.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            margin: EdgeInsets.only(left: 10.h),
            child: CustomImageView(
              imagePath: ImageConstant.imgHeart11889962,
              height: 40.h,
              width: 40.h,
            ),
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

  String? _validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Nama anak harus diisi';
    }
    return null;
  }

  String? _validateHeight(String? value) {
    if (value == null || value.isEmpty) {
      return 'Tinggi badan harus diisi';
    }
    final height = double.tryParse(value);
    if (height == null || height <= 0) {
      return 'Tinggi badan harus berupa angka positif';
    }
    return null;
  }

  String? _validateWeight(String? value) {
    if (value == null || value.isEmpty) {
      return 'Berat badan harus diisi';
    }
    final weight = double.tryParse(value);
    if (weight == null || weight <= 0) {
      return 'Berat badan harus berupa angka positif';
    }
    return null;
  }

  String? _validateBirthDate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Tanggal lahir harus diisi';
    }
    return null;
  }

  String? _validateAge(String? value) {
    if (value == null || value.isEmpty) {
      return 'Usia anak harus diisi';
    }
    return null;
  }

  String? _validateMeasurementDate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Tanggal penimbangan harus diisi';
    }
    return null;
  }

  void _selectBirthDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      birthDateController.text = "${picked.day}/${picked.month}/${picked.year}";
    }
  }

  void _selectMeasurementDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(Duration(days: 30)),
    );
    if (picked != null) {
      measurementDateController.text =
          "${picked.day}/${picked.month}/${picked.year}";
    }
  }

  void _onBackPressed(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.childHealthDashboardScreen);
  }

  void _onAnalysisPressed(BuildContext context) {
    if (_formKey.currentState?.validate() == true) {
      // Clear form fields after successful validation
      nameController.clear();
      heightController.clear();
      weightController.clear();
      birthDateController.clear();
      ageController.clear();
      measurementDateController.clear();

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Data berhasil dianalisis!'),
          backgroundColor: appTheme.teal_900,
        ),
      );

      // Navigate to dashboard
      Navigator.of(context).pushNamed(AppRoutes.childHealthDashboardScreen);
    }
  }
}
