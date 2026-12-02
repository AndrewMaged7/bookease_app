import 'package:bookease/core/colors/app_colors.dart';
import 'package:bookease/core/fonts/app_fonts.dart';
import 'package:bookease/core/routes/routes.dart';
import 'package:bookease/core/widgets/custom_btn.dart';
import 'package:bookease/features/home/presentation/cubit/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ServicesWidget extends StatelessWidget {
  final HomeCubit cubit;
  const ServicesWidget({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BlocBuilder<HomeCubit, HomeState>(
        bloc: cubit,
        builder: (context, state) {
          if (state is GetServicesLoading) {
            return Center(
              child: CircularProgressIndicator(color: AppColors.black),
            );
          } else if (state is GetServicesError) {
            return Center(child: Text(state.message));
          }
          return ListView.builder(
            padding: EdgeInsets.zero,
            itemCount: cubit.servicesModel?.data?.length ?? 0,
            itemBuilder: (context, index) {
              final id = cubit.servicesModel?.data?[index].id?.toString();
              return InkWell(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    Routes.bookings,
                    arguments: cubit.servicesModel?.data?[index],
                  );
                },
                child: Card(
                  margin: EdgeInsets.only(bottom: 10.h),
                  color: Colors.grey[400],
                  child: Padding(
                    padding: EdgeInsets.only(
                      top: 15.h,
                      bottom: 15.h,
                      left: 10.w,
                      right: 10.w,
                    ),
                    child: Row(
                      children: [
                        Image.network(
                          cubit.servicesModel?.data?[index].image ?? "",
                          height: 100.h,
                          width: 80.w,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Text('Not Found');
                          },
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      "${cubit.servicesModel?.data?[index].category} . ${cubit.servicesModel?.data?[index].city}",
                                      style: TextStyle(
                                        fontSize: AppFonts.title,
                                        color: AppColors.blue,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: id == null
                                        ? null
                                        : () {
                                            if (cubit.favorites.contains(id)) {
                                              cubit.deleteFavorite(id,); 
                                            } else {
                                              cubit.addToFavorites(id,); 
                                            }
                                          },
                                    icon: Icon(
                                      cubit.favorites.contains(id)
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color:  AppColors.black,
                                      size: 30.sp,
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                "${cubit.servicesModel?.data?[index].name}",
                                style: TextStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: 5.h),
                              Row(
                                children: [
                                  Icon(Icons.watch_later_outlined, size: 25.sp),
                                  SizedBox(width: 5.w),
                                  Text(
                                    "${cubit.servicesModel?.data?[index].durationMinutes} min",
                                    style: TextStyle(
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(width: 15.w),
                                  Icon(Icons.star_rate_rounded, size: 25.sp),
                                  SizedBox(width: 5.w),
                                  Text(
                                    "${cubit.servicesModel?.data?[index].rating}",
                                    style: TextStyle(
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 5.h),
                              Row(
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Starting from",
                                        style: TextStyle(
                                          fontSize: AppFonts.subTitle,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(height: 3.h),
                                      Text(
                                        "${cubit.servicesModel?.data?[index].price} EGP",
                                        style: TextStyle(
                                          fontSize: 24.sp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 40.w),
                                  CustomButton(
                                    label: "Book Now",
                                    height: 50,
                                    width: 80,
                                    borderRadius: 15,
                                    onClick: () {
                                      Navigator.pushNamed(context, Routes.bookings, arguments:cubit.servicesModel?.data?[index],);
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
