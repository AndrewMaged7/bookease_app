import 'dart:io';

import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/profile/data/models/edit_profile_model.dart';
import 'package:bookease/features/profile/domain/repo/profile_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class EditProfileUseCase {
  final ProfileRepo profileRepo;
  EditProfileUseCase({required this.profileRepo});
  Future<Either<Failure, ProfileResponseModel>> call({String? fullName, String? phone, String? city, File? avatar}) async {
    return await profileRepo.editProfile(
      fullName: fullName,
      phone: phone,
      city: city,
      avatar: avatar,
    );
  }
}