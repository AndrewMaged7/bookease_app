import 'package:bookease/core/colors/app_colors.dart';
import 'package:bookease/features/bookings/presentation/cubit/bookongs_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AvailableTimeWidget extends StatelessWidget {
  final BookingsCubit cubit;
  final String serviceId;
  final String label;
  final String status;
  final Color backgroundColor;

  const AvailableTimeWidget({
    super.key,
    required this.cubit,
    required this.serviceId,
    required this.label,
    required this.status,
    this.backgroundColor = AppColors.grey,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      width: 100.w,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label, style: const TextStyle(color: Colors.white)),
          SizedBox(height: 20.h),
          Text(status, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}
