import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/auth/data/models/auth_model.dart';
import 'package:bookease/features/auth/data/models/forgot_pass_model.dart';
import 'package:bookease/features/auth/data/models/vervecation_model.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepo {
  
  Future<Either<Failure, AuthModel>> register({
    required String fullName,
    required String email,
    String? phone,
    required String password,
  });

  Future<Either<Failure, AuthModel>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, ForgotPassModel>> forgotPassword({
    required String email,
  });

  Future<Either<Failure, VerificationModel>> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  });
}