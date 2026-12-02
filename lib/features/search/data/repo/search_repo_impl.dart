import 'package:bookease/core/errors/exeptions.dart';
import 'package:bookease/core/errors/failure_mapper.dart';
import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/search/data/models/search_model.dart';
import 'package:bookease/features/search/data/sources/search_data_source.dart';
import 'package:bookease/features/search/domain/repo/search_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SearchRepo)
class SearchRepoImpl implements SearchRepo {
  SearchDataSource searchDataSource;
  SearchRepoImpl(this.searchDataSource);

  @override
  Future<Either<Failure, SearchModel>> searchServices({String? query}) async {
    try {
      final response = await searchDataSource.searchServices(query: query);
      final data = SearchModel.fromJson(response.data);
      return Right(data);
    } on AppException catch (e) {
      return Left(FailureMapper.map(e));
    }
  }
}