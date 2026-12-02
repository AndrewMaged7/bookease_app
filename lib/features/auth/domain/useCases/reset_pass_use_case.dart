import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/auth/data/models/vervecation_model.dart';
import 'package:bookease/features/auth/domain/repo/auth_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class ResetPasswordUseCase {
  final AuthRepo authRepo;
  ResetPasswordUseCase(this.authRepo);

  Future<Either<Failure, VerificationModel>> call({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    return await authRepo.resetPassword(
      email: email,
      code: code,
      newPassword: newPassword,
    );
  }
}