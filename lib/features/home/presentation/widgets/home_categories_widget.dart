import 'package:bookease/core/colors/app_colors.dart';
import 'package:bookease/features/home/presentation/cubit/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeCategoriesWidget extends StatelessWidget {
  final HomeCubit cubit;
  const HomeCategoriesWidget({super.key,required this.cubit});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      bloc: cubit..getCategories(),
      builder: (context, state) {
        if(state is GetCategoriesLoading){
          return Center(child: CircularProgressIndicator(color: AppColors.grey,));
        }else if(state is GetCategoriesError){
          return Center(
            child: Text(state.message),
          );
        }
        return SizedBox(
          height: 40.h,
          width: double.infinity,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: cubit.categoriesModel?.data?.length,
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 3.w),
                child: ChoiceChip(
                  label: Text(cubit.categoriesModel?.data?[index].name ?? ""),
                  selected: cubit.tabIndex == index ? true : false,
                  backgroundColor: AppColors.grey,
                  labelStyle: TextStyle(color: Colors.white),
                  showCheckmark: false,
                  selectedColor: AppColors.black,
                  selectedShadowColor: AppColors.black,
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  onSelected: (value) {
                    cubit.chooseCategory(index,query: cubit.categoriesModel?.data?[index].name);
                  },
                  ),
              );
            },
          ),
        );
      },
    );
  }
}
