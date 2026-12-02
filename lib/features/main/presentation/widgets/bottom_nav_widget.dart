import 'package:bookease/core/colors/app_colors.dart';
import 'package:bookease/features/main/presentation/cubit/main_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BottomNavBar extends StatelessWidget {
  BottomNavBar({super.key, required this.mainCubit});

  final MainCubit mainCubit;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: mainCubit.currentIndex,
      onTap: mainCubit.changeTab,
      selectedItemColor: AppColors.black,
      unselectedItemColor: AppColors.grey,
      type: BottomNavigationBarType.fixed,
      items: <BottomNavigationBarItem>[
        BottomNavigationBarItem(
          icon: Icon(Icons.home,size: 30.sp,),
          label: 'Home'
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.bookmark,size: 30.sp,),
          label: 'My Bookings',
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.search,size: 30.sp,),
          label: 'Search',
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.person,size: 30.sp,),
          label: 'Profile',
        ),
      ],
    );
  }
}