import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/home/data/models/user_data_model.dart';
import 'package:bookease/features/home/domain/repo/home_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetUserDataUseCase {
  final HomeRepo homeRepo;
  GetUserDataUseCase(this.homeRepo);

  Future<Either<Failure, UserDataModel>> call() async {
    return await homeRepo.getProfile();
  }
}