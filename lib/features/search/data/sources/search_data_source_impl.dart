import 'package:bookease/core/api/api_manager.dart';
import 'package:bookease/features/search/data/sources/search_data_source.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SearchDataSource)
class SearchDataSourceImpl implements SearchDataSource {
  ApiManager apiManager;
  SearchDataSourceImpl(this.apiManager);
  @override
  Future<Response> searchServices({String? query}) async {
    return await apiManager.get(
      endPoint: apiManager.endPoints.services,
      queryParameters: {"category": query},
    );
  }
}