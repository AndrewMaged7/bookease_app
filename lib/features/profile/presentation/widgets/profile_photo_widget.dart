import 'package:bookease/core/api/end_points.dart';
import 'package:bookease/core/colors/app_colors.dart';
import 'package:bookease/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfilePhotoWidget extends StatelessWidget {
  final ProfileCubit cubit;

  const ProfilePhotoWidget({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 110,
        height: 110,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: BlocBuilder<ProfileCubit, ProfileState>(
                bloc: cubit,
                builder: (context, state) {
                  final avatar = cubit.profileModel?.data?.avatar;
                  ImageProvider image = const AssetImage(
                    'images/person_icon.png',
                  );
                  if (cubit.selectedImage != null) {
                    image = FileImage(cubit.selectedImage!);
                  } else if (avatar != null &&
                      avatar.isNotEmpty &&
                      !avatar.contains('data/user/')) {
                    image = NetworkImage(
                      Uri.parse(EndPoints().baseUrl).resolve(avatar).toString(),
                    );
                  }

                  return Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.black, width: 2),
                    ),
                    child: ClipOval(
                      child: Image(image: image, fit: BoxFit.cover),
                    ),
                  );
                },
              ),
            ),

            Positioned(
              bottom: 0,
              right: 0,
              child: InkWell(
                onTap: () {
                  cubit.pickProfileImage();
                },
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: const BoxDecoration(
                    color: AppColors.black,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.camera_alt,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
