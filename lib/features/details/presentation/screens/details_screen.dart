import 'package:bookease/core/colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dynamic data = ModalRoute.of(context)?.settings.arguments;
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 300.h,
            width: double.infinity,
            child: Image.network(
              data?.service?.image ?? 'https://via.placeholder.com/150',
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 20.h),
          Card(
            color: Colors.grey[300],
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${data?.service?.category} . ${data?.service?.city}",
                    style: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.bold,color: AppColors.blue),
                  ),
                  Text(
                    data?.service?.name ?? 'Unknown Service Name',
                    style: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.star, color: AppColors.black, size: 30.sp),
                      SizedBox(width: 5.w),
                      Text(
                        "${data?.service?.rating} (${data?.service?.reviewsCount} reviews)",
                        style: TextStyle(fontSize: 22 .sp),
                      ),
                      SizedBox(width: 20.w),
                      Icon(Icons.access_time, color: AppColors.black, size: 30.sp),
                      SizedBox(width: 5.w),
                      Text(
                        "${data?.service?.durationMinutes} min",
                        style: TextStyle(fontSize: 22.sp),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Text(
                    "${data?.service?.price} EGP",
                    style: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.bold,color: AppColors.blue),
                  ),
                  SizedBox(height: 10),
                  Text(
                    data?.service?.description ?? 'No description available.',
                    style: TextStyle(fontSize: 22.sp),
                  ),
                ],
              ),
            ),
          ),
          Card(
            color: Colors.grey[300],
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Specialist: ${data?.specialist?.fullName ?? 'Unknown'}",
                    style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold,color: AppColors.blue),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Container(
                        width: 70.w,
                        height: 70.h,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.black, width: 2),
                        ),
                        child: ClipOval(
                          child: Image.network(
                            data?.specialist?.avatar ?? '',
                            color: AppColors.black,
                            fit: BoxFit.cover),
                        ),
                      ),
                      SizedBox(width: 15.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            data?.specialist?.fullName ?? 'No email available.',
                            style: TextStyle(fontSize: 22.sp),
                          ),
                          SizedBox(height: 5.h),
                          Text(
                            data?.specialist?.title ?? 'No email available.',
                            style: TextStyle(fontSize: 22.sp),
                          ),
                          SizedBox(height: 5.h),
                          Row(
                            children: [
                              Icon(Icons.star, color: AppColors.black, size: 20.sp),
                              SizedBox(width: 5.w),
                              Text(
                                "${data?.specialist?.rating} (${data?.specialist?.reviewsCount} reviews)",
                                style: TextStyle(fontSize: 18.sp),
                              ),
                            ],
                          ),
                          SizedBox(height: 5.h),
                          Text(
                                "${data?.specialist?.experienceYears} years experience",
                                style: TextStyle(fontSize: 18.sp),
                              ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20.h),
          Center(
            child: Text(
              "Total ${data?.service?.price} EGP",
              style: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.bold,color: AppColors.blue),
            ),
          ),
        ],
      ),
    );
  }
}