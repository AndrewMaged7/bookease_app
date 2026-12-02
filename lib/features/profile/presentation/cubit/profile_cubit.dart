import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:bookease/core/DI/dependancy_injection.dart';
import 'package:bookease/core/services/app_services.dart';
import 'package:bookease/features/profile/data/models/edit_profile_model.dart';
import 'package:bookease/features/profile/data/models/profile_model.dart';
import 'package:bookease/features/profile/domain/useCases/edit_profile_use_case.dart';
import 'package:bookease/features/profile/domain/useCases/get_profile_use_case.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
part 'profile_state.dart';

@singleton
class ProfileCubit extends Cubit<ProfileState> {
  
  ProfileModel? profileModel;
  ProfileResponseModel? profileResponseModel;
  EditProfileUseCase editProfileUseCase;
  GetProfileUseCase getProfileUseCase;

  GlobalKey<FormState> editProfileFormKey = GlobalKey<FormState>();
  TextEditingController fullNameController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController avatarController = TextEditingController();
  ProfileCubit(this.getProfileUseCase, this.editProfileUseCase) : super(ProfileInitial());


  File? selectedImage;

  Future<void> getProfile() async {
    emit(GetProfileLoading());
    final data = await getProfileUseCase.call();
    return data.fold((failure) {
      emit(GetProfileError(failure.message));
    }, (profile) {
      profileModel = profile;
      emit(GetProfileSuccess());
    });
  }

  Future<void> editProfile({String? fullName, String? phone, String? city, File? avatar}) async {
    emit(EditProfileLoading());
    final data = await editProfileUseCase.call(fullName: fullName, phone: phone, city: city, avatar: avatar);
    return data.fold((failure) {
      emit(EditProfileError(failure.message));
    }, (profileResponse) {
      profileResponseModel = profileResponse;
      emit(EditProfileSuccess());
    });
  }

 Future<void> pickProfileImage() async {
  final imagePath = await getIt<AppServices>().pickImage();
  if (imagePath == null) return;
  selectedImage = File(imagePath);
  emit(ProfileImagePicked()); 
  await editProfile(avatar: selectedImage);
  if (state is EditProfileError) {
    print("Upload error: ${(state as EditProfileError).message}");
    selectedImage = null; 
    emit(ProfileImagePicked());
  } else {
    await getProfile(); 
  }
}


}
