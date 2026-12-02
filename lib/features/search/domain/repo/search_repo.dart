import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/search/data/models/search_model.dart';
import 'package:dartz/dartz.dart';

abstract class SearchRepo {
  Future<Either<Failure, SearchModel>> searchServices({String? query});
}

