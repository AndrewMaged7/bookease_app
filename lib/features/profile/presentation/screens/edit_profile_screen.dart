import 'package:bookease/core/DI/dependancy_injection.dart';
import 'package:bookease/core/colors/app_colors.dart';
import 'package:bookease/core/fonts/app_fonts.dart';
import 'package:bookease/core/routes/routes.dart';
import 'package:bookease/core/widgets/custom_btn.dart';
import 'package:bookease/core/widgets/custon_form_field.dart';
import 'package:bookease/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:bookease/features/profile/presentation/widgets/profile_photo_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditProfileScreen extends StatelessWidget {
  final ProfileCubit cubit = getIt<ProfileCubit>();
  EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: 80.h, left: 20.w, right: 20.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ProfilePhotoWidget(cubit: cubit),
              SizedBox(height: 20.h),
              Text(
                cubit.profileModel?.data?.email ?? 'User Name',
                style: TextStyle(
                  fontSize: AppFonts.title,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 30.h),
              Form(
                key: cubit.editProfileFormKey,
                child: BlocBuilder<ProfileCubit, ProfileState>(
                  bloc: cubit,
                  builder: (context, state) {
                    if (state is GetProfileError) {
                      return TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, Routes.main);
                        },
                        child: Text(
                          state.message,
                          style: const TextStyle(color: Colors.red),
                        ),
                      );
                    }
                    return Column(
                      children: [
                        CustomTextFormField(
                          controller: cubit.fullNameController,
                          label:cubit.profileModel?.data?.fullName ?? 'Full Name',
                          labelSize: 16,
                        ),
                        SizedBox(height: 20.h),
                        CustomTextFormField(
                          controller: cubit.cityController,
                          label:cubit.profileModel?.data?.city ?? 'City',
                          labelSize: 16,
                        ),
                        SizedBox(height: 20.h),
                        CustomTextFormField(
                          controller: cubit.phoneController,
                          label: cubit.profileModel?.data?.phone ?? 'Phone Number',
                          labelSize: 16,
                        ),
                        SizedBox(height: 230.h),
                        BlocConsumer<ProfileCubit, ProfileState>(
                          bloc: cubit,
                          listener: (context, state) {
                            if (state is EditProfileSuccess) {
                              Navigator.pushNamed(
                                context,Routes.profile
                              );
                            }
                          },
                          builder: (context, state) {
                            if (state is EditProfileLoading) {
                              return const Center(
                                child: CircularProgressIndicator(
                                  color: AppColors.black,
                                ),
                              );
                            } else if (state is EditProfileError) {
                              return TextButton(
                                onPressed: () {
                                  Navigator.pop(context, Routes.editProfile);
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
                              label: "Save Changes",
                              onClick: () {
                                if (cubit.editProfileFormKey.currentState!
                                    .validate()) {
                                  cubit.editProfile(
                                    fullName: cubit.fullNameController.text,
                                    city: cubit.cityController.text,
                                    phone: cubit.phoneController.text,
                                  );
                                }
                              },
                            );
                          },
                        ),
                      ],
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
