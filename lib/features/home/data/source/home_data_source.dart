import 'package:dio/dio.dart';

abstract class HomeDataSource {
  Future<Response> getCategories();
  Future<Response> filterCategories({String? query});
  Future<Response> addToFavorites(String id);
  Future<Response> getFavorites();
  Future<Response> deleteFavorite(String id);
  Future<Response> getProfile();
}