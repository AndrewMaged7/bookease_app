import 'package:dio/dio.dart';

abstract class SearchDataSource {
  Future<Response> searchServices({String? query});
}