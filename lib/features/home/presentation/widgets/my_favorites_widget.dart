import 'package:bookease/core/colors/app_colors.dart';
import 'package:bookease/core/fonts/app_fonts.dart';
import 'package:bookease/features/home/presentation/cubit/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyFavoritesWidget extends StatelessWidget {
  final HomeCubit cubit;
  const MyFavoritesWidget({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BlocBuilder<HomeCubit, HomeState>(
        bloc: cubit..getFavorites(),
        builder: (context, state) {
          if (state is GetFavoritesLoading) {
            return Center(child: CircularProgressIndicator(color: AppColors.black));
          } else if (state is GetFavoritesError) {
            return Center(child: Text(state.message));
          } else if (state is DeleteFavoriteError) {
            return Center(child: Text(state.message));
          } else if (cubit.favoritesModel?.data?.isEmpty ?? true) {
            return Center(child: Text("No favorites found", style: TextStyle(fontSize: AppFonts.title,color: AppColors.black),));
          }
          return ListView.builder(
            padding: EdgeInsets.zero,
            itemCount: cubit.favoritesModel?.data?.length ?? 0,
            itemBuilder: (context, index) {
              final id = cubit.favoritesModel?.data?[index].serviceId?.toString();
              return Card(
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
                        cubit.favoritesModel?.data?[index].image ?? "",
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
                                    "${cubit.favoritesModel?.data?[index].category} . ${cubit.favoritesModel?.data?[index].city}",
                                    style: TextStyle(
                                      fontSize: AppFonts.title,
                                      color: AppColors.blue,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    cubit.deleteFavorite(id!);
                                        },
                                  icon: Icon( Icons.favorite,color:AppColors.black,size: 30.sp,),
                                ),
                              ],
                            ),
                            Text(
                              "${cubit.favoritesModel?.data?[index].name}",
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
                                  "${cubit.favoritesModel?.data?[index].durationMinutes} min",
                                  style: TextStyle(
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(width: 15.w),
                                Icon(Icons.star_rate_rounded, size: 25.sp),
                                SizedBox(width: 5.w),
                                Text(
                                  "${cubit.favoritesModel?.data?[index].rating}",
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
                                      "${cubit.favoritesModel?.data?[index].price} EGP",
                                      style: TextStyle(
                                        fontSize: 24.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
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
