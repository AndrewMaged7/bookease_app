import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/home/data/models/categories_model.dart';
import 'package:bookease/features/home/data/models/delete_favorite_model.dart';
import 'package:bookease/features/home/data/models/favorite_modle.dart';
import 'package:bookease/features/home/data/models/services_model.dart';
import 'package:bookease/features/home/data/models/user_data_model.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRepo {
  Future<Either<Failure,CategoriesModel>> getCategories();
  Future<Either<Failure,ServicesModel>> filterCategories({String? query});
  Future<Either<Failure,FavoritesModel>> addToFavorites(String id);
  Future<Either<Failure,FavoritesModel>> getFavorites();
  Future<Either<Failure,DeleteFavoriteModel>> deleteFavorite(String id);
  Future<Either<Failure,UserDataModel>> getProfile();
}