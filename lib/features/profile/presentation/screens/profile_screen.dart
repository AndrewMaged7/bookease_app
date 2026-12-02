import 'package:bookease/core/DI/dependancy_injection.dart';
import 'package:bookease/core/cache/cache.dart';
import 'package:bookease/core/fonts/app_fonts.dart';
import 'package:bookease/core/routes/routes.dart';
import 'package:bookease/core/widgets/custom_btn.dart';
import 'package:bookease/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:bookease/features/home/presentation/cubit/home_cubit.dart';
import 'package:bookease/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:bookease/features/profile/presentation/widgets/profile_photo_widget.dart';
import 'package:bookease/features/profile/presentation/widgets/user_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileScreen extends StatelessWidget {
  final ProfileCubit cubit = getIt<ProfileCubit>()..getProfile();
  ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProfilePhotoWidget(cubit: cubit),
              UserInfo(cubit: cubit),
              SizedBox(height: 20),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 70.w),
                child: CustomButton(
                  label: 'Edit Profile',
                  height: 50,
                  width: 200,
                  borderRadius: 10,
                  showImg: true,
                  icon: Icons.edit,
                  onClick: () {
                    Navigator.pushNamed(context, Routes.editProfile);
                  },
                ),
              ),
              SizedBox(height: 50.h),
              Text(
                'BOOKING & ACTIVITIES',
                style: TextStyle(
                  fontSize: AppFonts.title,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 30.h),
              InkWell(
                onTap: () {
                  Navigator.pushNamed(context, Routes.myBookingsScreen);
                },
                child: Text(
                  'My Bookings',
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 30.h),
              InkWell(
                onTap: () {
                  Navigator.pushNamed(context, Routes.favorites);
                },
                child: Text(
                  'My Favorites',
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Spacer(),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: CustomButton(
                  label: 'Logout',
                  height: 50,
                  width: double.infinity,
                  borderRadius: 15,
                  color: const Color.fromARGB(255, 243, 211, 209),
                  textColor: Colors.red,
                  onClick: () async {
                    await HiveCacheHelper.removeData("token");
                    getIt<AuthCubit>().clearLoginCredentials();
                    final homeCubit = getIt<HomeCubit>();
                    homeCubit.favorites = {};
                    homeCubit.favoritesModel = null;
                    Navigator.pushReplacementNamed(context, Routes.login);
                  },
                ),
              ),
              SizedBox(height: 80.h),
            ],
          ),
        ),
      ),
    );
  }
}
