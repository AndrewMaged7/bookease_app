import 'dart:io';

import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/profile/data/models/edit_profile_model.dart';
import 'package:bookease/features/profile/data/models/profile_model.dart';
import 'package:dartz/dartz.dart';

abstract class ProfileRepo {
  Future<Either<Failure, ProfileModel>> getProfile();
  Future<Either<Failure, ProfileResponseModel>> editProfile({String? fullName, String? phone, String? city, File? avatar});
}