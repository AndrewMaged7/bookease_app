import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/home/data/models/favorite_modle.dart';
import 'package:bookease/features/home/domain/repo/home_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetFavoritesUseCase {
  final HomeRepo repo;
  GetFavoritesUseCase(this.repo);

  Future<Either<Failure, FavoritesModel>> call() async {
    return await repo.getFavorites();
  }
}