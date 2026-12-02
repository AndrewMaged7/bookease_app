import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/search/data/models/search_model.dart';
import 'package:bookease/features/search/domain/repo/search_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class SearchUseCase {
  final SearchRepo searchRepo;

  SearchUseCase(this.searchRepo);

  Future<Either<Failure, SearchModel>> call({String? query}) async {
    return await searchRepo.searchServices(query: query);
  }
}