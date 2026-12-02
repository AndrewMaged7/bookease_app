import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/home/data/models/services_model.dart';
import 'package:bookease/features/home/domain/repo/home_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetServicesUseCase {
  HomeRepo repo;
  GetServicesUseCase(this.repo);

  Future<Either<Failure, ServicesModel>> call({String? query}) async {
    return await repo.filterCategories(query: query);
  }
}