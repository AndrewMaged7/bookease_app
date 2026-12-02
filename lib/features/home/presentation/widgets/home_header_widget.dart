import 'package:bookease/core/colors/app_colors.dart';
import 'package:bookease/core/fonts/app_fonts.dart';
import 'package:bookease/features/home/presentation/cubit/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeHeaderWidget extends StatelessWidget {
  final HomeCubit cubit;
  const HomeHeaderWidget({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 50.h),
        BlocBuilder<HomeCubit, HomeState>(
          bloc: cubit..getProfile(),
          builder: (context, state) {
            if (state is GetProfileError) {
              return Text(
                "Error: ${state.message}",
                style: TextStyle(
                  fontSize: AppFonts.title,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              );
            }
            return Text(
              "Hello, ${cubit.userDataModel?.data?.fullName ?? ''}",
              style: TextStyle(
                fontSize: AppFonts.title,
                fontWeight: FontWeight.bold,
              ),
            );
          },
        ),
        Text(
          "Find and book trusted services nearby in Egypt",
          style: TextStyle(
            fontSize: AppFonts.subTitle,
            color: AppColors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
