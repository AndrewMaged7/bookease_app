import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/auth/data/models/forgot_pass_model.dart';
import 'package:bookease/features/auth/domain/repo/auth_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class ForgotPassUseCase {
  final AuthRepo authRepo;
  ForgotPassUseCase({required this.authRepo});

  Future<Either<Failure, ForgotPassModel>> call({required String email}) {
    return authRepo.forgotPassword(email: email);
  }
}