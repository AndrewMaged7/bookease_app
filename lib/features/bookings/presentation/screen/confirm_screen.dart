import 'package:bookease/core/colors/app_colors.dart';
import 'package:bookease/core/widgets/custom_btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ConfirmScreen extends StatelessWidget {
  const ConfirmScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 150.h),
          Center(
            child: Container(
              alignment: Alignment.center,
              child: Icon(
                Icons.check_circle_outline,
                color: AppColors.grey,
                size: 150.sp,
              ),
            ),
          ),
          SizedBox(height: 20.h),
          Text('Booking Confirmed', style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),),
          Spacer(),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: CustomButton(
              onClick: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              height: 60,
              width: double.infinity,
              borderRadius: 15,
              color: AppColors.grey,
              label: 'Back to Home',
            ),
          ),
          SizedBox(height: 100.h),
        ],
      ),
    );
  }
}