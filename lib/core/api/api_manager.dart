import 'package:bookease/core/api/end_points.dart';
import 'package:bookease/core/cache/cache.dart';
import 'package:bookease/core/errors/error_handler.dart';
import 'package:bookease/core/errors/exeptions.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@singleton
class ApiManager {
  late Dio dio;
  EndPoints endPoints;

  ApiManager(this.endPoints) {
    dio = Dio(
      BaseOptions(
        baseUrl: endPoints.baseUrl,
        followRedirects: false,
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
        receiveDataWhenStatusError: true,
        validateStatus: (status) {
          return status != null && status >= 200 && status < 300;
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final String? token = HiveCacheHelper.getData('token');
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
      ),
    );
  }

  Future<Response> post({
    required String endPoint,
    dynamic data,
    Map<String, dynamic>? extra,
  }) async {
    try {
      return await dio.post(
        endPoint,
        data: data,
        options: Options(extra: extra),
      );
    } on DioException catch (e) {
      throw ErrorHandler.handle(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  Future<Response> get({
    required String endPoint,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await dio.get(endPoint, queryParameters: queryParameters);
    } on DioException catch (e) {
      throw ErrorHandler.handle(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  Future<Response> patch({
    required String endPoint,
    dynamic data,
  }) async {
    try {
      return await dio.patch(endPoint, data: data);
    } on DioException catch (e) {
      throw ErrorHandler.handle(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  Future<Response> delete({
    required String endPoint,
    Map<String, dynamic>? data,
  }) async {
    try {
      return await dio.delete(endPoint, data: data);
    } on DioException catch (e) {
      throw ErrorHandler.handle(e);
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }
}