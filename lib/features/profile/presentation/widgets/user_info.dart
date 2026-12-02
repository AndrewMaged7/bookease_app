import 'package:bookease/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UserInfo extends StatelessWidget {
  final ProfileCubit cubit;
  const UserInfo({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      bloc: cubit,
      builder: (context, state) {
        return Column(
          children: [
            SizedBox(height: 50.h),
            SizedBox(height: 10.h),
            Text(
              cubit.profileModel?.data?.fullName ?? 'User Name',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5.h),
            Text(cubit.profileModel?.data?.email ?? 'john.doe@example.com', style: TextStyle(fontSize: 16)),
            SizedBox(height: 10.h),
            Row(
              children: [
                SizedBox(width: 25.w),
                Icon(Icons.phone, size: 16.sp),
                SizedBox(width: 5.w),
                Expanded(child: Text(cubit.profileModel?.data?.phone ?? '+1 234 567 890', style: TextStyle(fontSize: 16))),
                SizedBox(width: 25.w),
                Icon(Icons.location_on, size: 16.sp),
                SizedBox(width: 5.w),
                Expanded(child: Text(cubit.profileModel?.data?.city ?? '123 Main St, City, Country', style: TextStyle(fontSize: 16))),
              ],
            ),
          ],
        );
      },
    );
  }
}
