import 'dart:io';

import 'package:bookease/core/errors/exeptions.dart';
import 'package:bookease/core/errors/failure_mapper.dart';
import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/profile/data/models/edit_profile_model.dart';
import 'package:bookease/features/profile/data/models/profile_model.dart';
import 'package:bookease/features/profile/data/sources/profile_data_source.dart';
import 'package:bookease/features/profile/domain/repo/profile_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProfileRepo)
class ProfileRepoImpl implements ProfileRepo {
  ProfileDataSource profileDataSource;
  ProfileRepoImpl(this.profileDataSource);
  @override
  Future<Either<Failure, ProfileModel>> getProfile() async {
    try {
      final response = await profileDataSource.getProfile();
      final profileModel = ProfileModel.fromJson(response.data);
      return Right(profileModel);
    } on AppException catch (e) {
      return Left(FailureMapper.map(e));
    }
  }

  @override
  Future<Either<Failure, ProfileResponseModel>> editProfile({String? fullName, String? phone, String? city, File? avatar}) async {
    try {
      final response = await profileDataSource.editProfile(
        fullName: fullName,
        phone: phone,
        city: city,
        avatar: avatar,
      );
      final profileResponseModel = ProfileResponseModel.fromJson(response.data);
      return Right(profileResponseModel);
    } on AppException catch (e) {
      return Left(FailureMapper.map(e));
    }
  }
}