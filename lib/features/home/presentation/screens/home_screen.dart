import 'package:bookease/core/DI/dependancy_injection.dart';
import 'package:bookease/features/home/presentation/cubit/home_cubit.dart';
import 'package:bookease/features/home/presentation/widgets/home_categories_widget.dart';
import 'package:bookease/features/home/presentation/widgets/home_header_widget.dart';
import 'package:bookease/features/home/presentation/widgets/services_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatelessWidget {
  final HomeCubit cubit = getIt<HomeCubit>()..loadServices();
  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HomeHeaderWidget(cubit: cubit,),
          SizedBox(height: 10.h),
          HomeCategoriesWidget(cubit: cubit,),
          SizedBox(height: 10.h),
          ServicesWidget(cubit: cubit,),
        ],
      ),
    );
  }
}