import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/auth/data/models/auth_model.dart';
import 'package:bookease/features/auth/domain/repo/auth_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoginUseCase {

  final AuthRepo authRepo;
  LoginUseCase(this.authRepo);
  
  Future<Either<Failure, AuthModel>> call({required String email, required String password}) {
    return authRepo.login(email: email, password: password);
  }
}