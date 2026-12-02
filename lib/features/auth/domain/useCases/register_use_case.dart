import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/auth/data/models/auth_model.dart';
import 'package:bookease/features/auth/domain/repo/auth_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class RegisterUseCase {
  final AuthRepo authRepo;
  RegisterUseCase(this.authRepo);

  Future<Either<Failure, AuthModel>> call({
    required String fullName,
    required String email,
    String? phone,
    required String password,
  }) async {
    return await authRepo.register(
      fullName: fullName,
      email: email,
      phone: phone,
      password: password,
    );
  }
}