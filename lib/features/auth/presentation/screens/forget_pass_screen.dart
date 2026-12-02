import 'package:bookease/core/DI/dependancy_injection.dart';
import 'package:bookease/core/colors/app_colors.dart';
import 'package:bookease/core/fonts/app_fonts.dart';
import 'package:bookease/core/routes/routes.dart';
import 'package:bookease/core/widgets/custom_btn.dart';
import 'package:bookease/core/widgets/custon_form_field.dart';
import 'package:bookease/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ForgetPassScreen extends StatelessWidget {
  final AuthCubit authCubit = getIt<AuthCubit>();
  ForgetPassScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              SizedBox(height: 50.h),
              Text(
                "Forget Password",
                style: TextStyle(
                  fontSize: AppFonts.title,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Enter your email to reset your password",
                style: TextStyle(
                  fontSize: AppFonts.subTitle,
                  color: AppColors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 30.h),
              CustomTextFormField(
                controller: authCubit.forgetPassController,
                label: 'Email',
                labelSize: 16,
              ),
              SizedBox(height: 30.h),
              BlocListener<AuthCubit, AuthState>(
                bloc: authCubit,
                listener: (context, state) {
                  if (state is ForgotPassSuccess) {
                    Navigator.pushNamed(context, Routes.otpScreen);
                  }
                },
                child: BlocBuilder<AuthCubit, AuthState>(
                  bloc: authCubit,
                  builder: (context, state) {
                    if (state is ForgotPassLoading) {
                      return const Center(
                        child: CircularProgressIndicator(color: AppColors.black),
                      );
                    } else if (state is ForgotPassError) {
                      return Text(
                        state.message,
                        style: const TextStyle(color: Colors.red),
                      );
                    }
                    return CustomButton(
                      label: "Send",
                      height: 50,
                      width: double.infinity,
                      borderRadius: 15,
                      onClick: () async {
                        await authCubit.forgotPassword(
                          email: authCubit.forgetPassController.text,
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
