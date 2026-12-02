import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/profile/data/models/profile_model.dart';
import 'package:bookease/features/profile/domain/repo/profile_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetProfileUseCase {
  ProfileRepo profileRepo;
  GetProfileUseCase(this.profileRepo);
  Future<Either<Failure, ProfileModel>> call() async {
    return await profileRepo.getProfile();
  }
}