import 'package:dio/dio.dart';

abstract class AuthDataSource {

  Future<Response> register({
    required String fullName,
    required String email,
    String? phone,
    required String password,
  });

  Future<Response> login({
    required String email,
    required String password,
  });

  Future<Response> forgotPassword({
    required String email,
  });

  Future<Response> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  });

}