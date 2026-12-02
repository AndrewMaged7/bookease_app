import 'package:bookease/core/api/api_manager.dart';
import 'package:bookease/features/home/data/source/home_data_source.dart';
import 'package:dio/src/response.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: HomeDataSource)
class HomeDataSourceImpl implements HomeDataSource {
  ApiManager apiManager;
  HomeDataSourceImpl(this.apiManager);
  @override
  Future<Response<dynamic>> getCategories() async {
    return await apiManager.get(endPoint: apiManager.endPoints.categories);
  }

  @override
  Future<Response<dynamic>> filterCategories({String? query}) async {
    return await apiManager.get(endPoint: apiManager.endPoints.services,queryParameters: {"q": query,});
  }

  @override
  Future<Response<dynamic>> addToFavorites(String id) async {
    return await apiManager.post(endPoint: apiManager.endPoints.favorites,data: {"serviceId": id,});
  }

  @override
  Future<Response<dynamic>> getFavorites() async {
    return await apiManager.get(endPoint: apiManager.endPoints.favorites);
  }

  @override
  Future<Response<dynamic>> deleteFavorite(String id) async {
    return await apiManager.delete(endPoint: "${apiManager.endPoints.favorites}/$id");
  }

  @override
  Future<Response<dynamic>> getProfile() async {
    return await apiManager.get(
      endPoint: apiManager.endPoints.profile,
    );
  }

}