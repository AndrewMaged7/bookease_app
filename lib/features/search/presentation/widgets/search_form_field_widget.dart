import 'package:bookease/core/colors/app_colors.dart';
import 'package:bookease/features/search/presentation/cubit/search_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchFormFieldWidget extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final double? labelSize;
  final Color? labelColor;
  final bool obscureText;
  final Widget? suffixIcon;
  final SearchCubit cubit;

  const SearchFormFieldWidget({
    super.key,
    required this.controller,
    required this.label,
    this.suffixIcon,
    this.labelSize = 16.0,
    this.labelColor = AppColors.black,
    this.obscureText = false,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      cursorColor: AppColors.black,
      obscureText: obscureText,
      onChanged: (value) {
        cubit.onChanged(value);
      },
      decoration: InputDecoration(
        suffixIcon: suffixIcon,
        label: Text(
          label,
          style: TextStyle(
            color: labelColor ?? Theme.of(context).iconTheme.color,
            fontSize: (labelSize ?? 16).sp,
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6.r),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6.r),
          borderSide: BorderSide(
            color: AppColors.black,
            width: 2.w,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6.r),
          borderSide: BorderSide(
            color: AppColors.black,
            width: 2.w,
          ),
        ),
      ),
    );
  }
}