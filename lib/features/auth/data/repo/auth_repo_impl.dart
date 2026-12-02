import 'package:bookease/core/cache/cache.dart';
import 'package:bookease/core/errors/exeptions.dart';
import 'package:bookease/core/errors/failure_mapper.dart';
import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/auth/data/models/auth_model.dart';
import 'package:bookease/features/auth/data/models/forgot_pass_model.dart';
import 'package:bookease/features/auth/data/models/vervecation_model.dart';
import 'package:bookease/features/auth/data/sources/auth_data_source.dart';
import 'package:bookease/features/auth/domain/repo/auth_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: AuthRepo)
class AuthRepoImpl implements AuthRepo {
  AuthDataSource authDataSource;
  AuthRepoImpl(this.authDataSource);
  @override
  Future<Either<Failure, AuthModel>> register({
    required String fullName,
    required String email,
    String? phone,
    required String password,
  }) async {
    try {
      final response = await authDataSource.register(
        fullName: fullName,
        email: email,
        phone: phone,
        password: password,
      );
      final authModel = AuthModel.fromJson(response.data);
      HiveCacheHelper.saveData('token', authModel.token);
      return Right(authModel);
    } on AppException catch (e) {
      return Left(FailureMapper.map(e));
    }
  }

  @override
  Future<Either<Failure, AuthModel>> login({required String email, required String password}) async {
    try {
      final response = await authDataSource.login(
        email: email,
        password: password,
      );
      final authModel = AuthModel.fromJson(response.data);
      HiveCacheHelper.saveData('token', authModel.token);
      return Right(authModel);
    } on AppException catch (e) {
      return Left(FailureMapper.map(e));
    }
  }
  @override
  Future<Either<Failure, ForgotPassModel>> forgotPassword({required String email}) async {
    try {
      final response = await authDataSource.forgotPassword(email: email);
      final forgotModel = ForgotPassModel.fromJson(response.data);
      return Right(forgotModel);
    } on AppException catch (e) {
      return Left(FailureMapper.map(e));
    }
  }

  @override
  Future<Either<Failure, VerificationModel>> resetPassword({required String email, required String code, required String newPassword}) async {
    try {
      final response = await authDataSource.resetPassword(
        email: email,
        code: code,
        newPassword: newPassword,
      );
      final verificationModel = VerificationModel.fromJson(response.data);
      return Right(verificationModel);
    } on AppException catch (e) {
      return Left(FailureMapper.map(e));
    }
  }
}