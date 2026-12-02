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

class LoginScreen extends StatelessWidget {
  final AuthCubit authCubit = getIt<AuthCubit>();
  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: 80.h, left: 20.w, right: 20.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: Image.asset(
                  'images/app_icon.jfif',
                  width: 150.w,
                  height: 150.h,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                'Welcome Back',
                style: TextStyle(
                  fontSize: AppFonts.title,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                'Sign in to manage your account and',
                style: TextStyle(
                  fontSize: AppFonts.subTitle,
                  color: AppColors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'access all features.',
                style: TextStyle(
                  fontSize: AppFonts.subTitle,
                  color: AppColors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 30.h),
              Form(
                key: authCubit.loginFormKey,
                child: Column(
                  children: [
                    CustomTextFormField(
                      controller: authCubit.loginEmailController,
                      label: 'Email',
                      labelSize: 16,
                    ),
                    SizedBox(height: 20.h),
                    BlocBuilder<AuthCubit, AuthState>(
                      bloc: authCubit,
                      builder: (context, state) {
                        return CustomTextFormField(
                          controller: authCubit.loginPasswordController,
                          label: 'Password',
                          labelSize: 16,
                          obscureText: authCubit.isPassVisible,
                          suffixIcon: IconButton(
                            icon: Icon(
                              authCubit.isPassVisible
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: () {
                              authCubit.passVisible();
                            },
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 10.h),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, Routes.forgetPass);
                        },
                        child: Text(
                          'Forgot Password?',
                          style: TextStyle(
                            fontSize: AppFonts.subTitle,
                            color: AppColors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 50.h),
                    BlocConsumer<AuthCubit, AuthState>(
                      bloc: authCubit,
                      listener: (context, state) {
                        if(state is AuthSuccess) {
                          Navigator.pushNamedAndRemoveUntil(context, Routes.main, (route) => false);
                        }
                      },
                      builder: (context, state) {
                        if (state is AuthLoading) {
                          return const Center(
                            child: CircularProgressIndicator(color: AppColors.black,),
                          );
                        }else if (state is AuthError) {
                          return TextButton(
                            onPressed: () {
                              Navigator.pushNamed(context, Routes.login);
                            },
                            child: Text(
                              state.message,
                              style: const TextStyle(color: Colors.red),
                            ),
                          );
                        } 
                        return CustomButton(
                          height: 60,
                          borderRadius: 15,
                          width: double.infinity,
                          label: "Log in",
                          onClick: () {
                            if (authCubit.loginFormKey.currentState!
                                .validate()) {
                              authCubit.login(
                                email: authCubit.loginEmailController.text,
                                password: authCubit.loginPasswordController.text
                              );
                            }
                          },
                        );
                      },
                    ),
                    SizedBox(height: 20.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account?",
                          style: TextStyle(
                            fontSize: AppFonts.subTitle,
                            color: AppColors.grey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, Routes.register);
                          },
                          child: Text(
                            'Sign Up',
                            style: TextStyle(
                              fontSize: AppFonts.subTitle,
                              color: AppColors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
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
  }
}
