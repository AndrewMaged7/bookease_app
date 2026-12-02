import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/home/data/models/categories_model.dart';
import 'package:bookease/features/home/domain/repo/home_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetCategoriesUseCase {
  HomeRepo repo;
  GetCategoriesUseCase(this.repo);

  Future<Either<Failure,CategoriesModel>> call() async {
    return await repo.getCategories();
  }
}