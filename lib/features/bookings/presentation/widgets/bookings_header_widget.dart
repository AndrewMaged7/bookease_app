import 'package:bookease/core/colors/app_colors.dart';
import 'package:bookease/core/fonts/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BookingsHeaderWidget extends StatelessWidget {
  const BookingsHeaderWidget({super.key, required this.imgUrl, required this.category, required this.rate, required this.name, required this.duration, required this.price});

  final String imgUrl;
  final String category;
  final String rate;
  final String name;
  final String duration;
  final String price;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Row(
        children: [
          Image.network(
            imgUrl,
            height: 100.h,
            width: 100.w,
            fit: BoxFit.cover,
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        category,
                        style: TextStyle(
                          fontSize: AppFonts.title,
                          fontWeight: FontWeight.bold,
                          color: AppColors.blue,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.star_rate_rounded,
                      size: 30.sp,
                      color: AppColors.grey,
                    ),
                    Text(
                      rate,
                      style: TextStyle(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 15.w),
                  ],
                ),
                SizedBox(height: 5.h),
                Text(
                  name,
                  style: TextStyle(
                    fontSize: AppFonts.title,
                    color: AppColors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5.h),
                Row(
                  children: [
                    Icon(
                      Icons.watch_later_outlined,
                      size: 25.sp,
                      color: AppColors.grey,
                    ),
                    SizedBox(width: 5.w),
                    Text(
                      duration,
                      style: TextStyle(
                        fontSize: AppFonts.subTitle,
                        fontWeight: FontWeight.bold,
                        color: AppColors.grey,
                      ),
                    ),
                    SizedBox(width: 20.w),
                    Text(
                      price,
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
