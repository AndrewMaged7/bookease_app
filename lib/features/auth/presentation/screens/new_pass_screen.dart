import 'package:bookease/core/DI/dependancy_injection.dart';
import 'package:bookease/core/colors/app_colors.dart';
import 'package:bookease/core/fonts/app_fonts.dart';
import 'package:bookease/core/routes/routes.dart';
import 'package:bookease/core/widgets/custom_btn.dart';
import 'package:bookease/core/widgets/custon_form_field.dart';
import 'package:bookease/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NewPassScreen extends StatelessWidget {
  final AuthCubit authCubit = getIt<AuthCubit>();
  NewPassScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              SizedBox(height: 50.h,),
              Text("New Password",style: TextStyle(fontSize: AppFonts.title,fontWeight: FontWeight.bold),),
              Text("Enter your new password",style: TextStyle(fontSize: AppFonts.subTitle,color: AppColors.grey,fontWeight: FontWeight.w500),),
              SizedBox(height: 30.h,),
              CustomTextFormField(
                controller: authCubit.newPassController,
                label: 'Password',
                labelSize: 16,
              ),
              SizedBox(height: 30.h,),
              CustomTextFormField(
                controller: authCubit.confirmNewPassController,
                label: 'Confirm Password',
                labelSize: 16,
              ),
              SizedBox(height: 20.h,),
              CustomButton(
                label: "Set Password",
                height: 50,
                width: double.infinity,
                borderRadius: 15,
                onClick: () {
                  Navigator.pushNamed(context, Routes.otpScreen);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}