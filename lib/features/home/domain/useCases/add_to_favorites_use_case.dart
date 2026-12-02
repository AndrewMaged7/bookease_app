import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/home/data/models/favorite_modle.dart';
import 'package:bookease/features/home/domain/repo/home_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class AddToFavoritesUseCase {
  final HomeRepo homeRepo;
  AddToFavoritesUseCase(this.homeRepo);

  Future<Either<Failure, FavoritesModel>> call(String id) async {
    return await homeRepo.addToFavorites(id);
  }
}