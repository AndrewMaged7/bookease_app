import 'package:bookease/core/api/api_manager.dart';
import 'package:bookease/features/auth/data/sources/auth_data_source.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: AuthDataSource)
class AuthDataSourceImpl implements AuthDataSource {
  ApiManager apiManager;
  AuthDataSourceImpl(this.apiManager);

  @override
  Future<Response> register({
    required String fullName,
    required String email,
    String? phone,
    required String password,
  }) async {
    return await apiManager.post(
      endPoint: apiManager.endPoints.register,
      data: {
        "fullName": fullName,
        "email": email,
        "phone": phone,
        "password": password,
      },
    );

    
  }

  @override
  Future<Response<dynamic>> login({required String email, required String password}) async {
    return await apiManager.post(
      endPoint: apiManager.endPoints.login,
      data: {
        "email": email,
        "password": password,
      },
    );
  }

  @override
  Future<Response<dynamic>> forgotPassword({required String email}) async {
    return await apiManager.post(
      endPoint: apiManager.endPoints.forgotPassword,
      data: {
        "email": email,
      },
    );
  }

  @override
  Future<Response<dynamic>> resetPassword({required String email, required String code, required String newPassword}) async {
    return await apiManager.post(
      endPoint: apiManager.endPoints.resetPassword,
      data: {
        "email": email,
        "code": code,
        "newPassword": newPassword,
      },
    );
  }
}