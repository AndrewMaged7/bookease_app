import 'package:bookease/core/colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  final String label;
  final num height, width;
  final Color color;
  final bool isPressed;
  final Color textColor;
  final num borderRadius;
  final IconData? icon;
  final bool? showImg;
  final VoidCallback? onClick;

  const CustomButton({
    super.key,
    required this.label,
    this.onClick,
    required this.height,
    required this.width,
    this.color = AppColors.black,
    this.isPressed = false,
    this.borderRadius = 6,
    this.textColor = Colors.white,
    this.icon,
    this.showImg = false,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      height: height.h,
      minWidth: width.w,
      color: isPressed ? Colors.white : color,
      textColor: Theme.of(context).iconTheme.color,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius.r),
      ),
      onPressed: onClick,
      child: icon != null && icon != "" ? Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon!, size: 30.sp,color: textColor,), 
          SizedBox(width: 20.w),
          Text(
            label,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
        ],
      ) : Text(
            label,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
    );
  }
}