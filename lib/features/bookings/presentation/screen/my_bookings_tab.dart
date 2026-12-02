import 'package:bookease/core/DI/dependancy_injection.dart';
import 'package:bookease/core/colors/app_colors.dart';
import 'package:bookease/core/fonts/app_fonts.dart';
import 'package:bookease/core/widgets/custom_btn.dart';
import 'package:bookease/features/bookings/presentation/cubit/bookongs_cubit.dart';
import 'package:bookease/features/bookings/presentation/widgets/my_bookings_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyBookingsTab extends StatelessWidget {
  final BookingsCubit cubit = getIt<BookingsCubit>();
  MyBookingsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'My Bookings',
              style: TextStyle(
                fontSize: AppFonts.title,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20.h),
            BlocBuilder<BookingsCubit, DetailsState>(
              bloc: cubit,
              builder: (context, state) {
                return Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        label: 'Upcoming',
                        height: 40,
                        width: double.infinity,
                        borderRadius: 15,
                        color: cubit.index == 1
                            ? AppColors.grey
                            : AppColors.black,
                        onClick: () {
                          cubit.index = 0;
                          cubit.selectMyBookings("upcoming");
                        },
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: CustomButton(
                        label: 'Past',
                        height: 40,
                        width: double.infinity,
                        color: cubit.index == 1
                            ? AppColors.black
                            : AppColors.grey,
                        borderRadius: 10,
                        onClick: () {
                          cubit.index = 1;
                          cubit.selectMyBookings("past");
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
            MyBookingsWidget(cubit: cubit),
          ],
        ),
      ),
    );
  }
}
