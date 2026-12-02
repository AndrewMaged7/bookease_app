import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/home/data/models/delete_favorite_model.dart';
import 'package:bookease/features/home/domain/repo/home_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class DeleteFavoriteUseCase {
  final HomeRepo homeRepo;
  DeleteFavoriteUseCase(this.homeRepo);

  Future<Either<Failure, DeleteFavoriteModel>> call(String id) async {
    return await homeRepo.deleteFavorite(id);
  }
}