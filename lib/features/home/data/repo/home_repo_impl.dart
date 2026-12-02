import 'package:bookease/core/errors/exeptions.dart';
import 'package:bookease/core/errors/failure_mapper.dart';
import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/home/data/models/categories_model.dart';
import 'package:bookease/features/home/data/models/delete_favorite_model.dart';
import 'package:bookease/features/home/data/models/favorite_modle.dart';
import 'package:bookease/features/home/data/models/services_model.dart';
import 'package:bookease/features/home/data/models/user_data_model.dart';
import 'package:bookease/features/home/data/source/home_data_source.dart';
import 'package:bookease/features/home/domain/repo/home_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: HomeRepo)
class HomeRepoImpl implements HomeRepo {
  HomeDataSource dataSource;
  HomeRepoImpl(this.dataSource);
  @override
  Future<Either<Failure, CategoriesModel>> getCategories() async {
    try{
      final response = await dataSource.getCategories();
      final data = CategoriesModel.fromJson(response.data);
      return Right(data);
    } on AppException catch (e){
      return left(FailureMapper.map(e));
    }
  }

  @override
  Future<Either<Failure, ServicesModel>> filterCategories({String? query}) async {
    try{
      final response = await dataSource.filterCategories(query: query);
      final data = ServicesModel.fromJson(response.data);
      return Right(data);
    } on AppException catch (e){
      return left(FailureMapper.map(e));
    }
  }

  @override
  Future<Either<Failure, FavoritesModel>> addToFavorites(String id) async {
    try{
      final response = await dataSource.addToFavorites(id);
      final data = FavoritesModel.fromJson(response.data);
      return Right(data);
    } on AppException catch (e){
      return left(FailureMapper.map(e));
    }
  }

  @override
  Future<Either<Failure, FavoritesModel>> getFavorites() async {
    try{
      final response = await dataSource.getFavorites();
      final data = FavoritesModel.fromJson(response.data);
      return Right(data);
    } on AppException catch (e){
      return left(FailureMapper.map(e));
    }
  }

  @override
  Future<Either<Failure, DeleteFavoriteModel>> deleteFavorite(String id) async {
    try{
      final response = await dataSource.deleteFavorite(id);
      final data = DeleteFavoriteModel.fromJson(response.data);
      return Right(data);
    } on AppException catch (e){
      return left(FailureMapper.map(e));
    }
  }

  @override
  Future<Either<Failure, UserDataModel>> getProfile() async {
    try{
      final response = await dataSource.getProfile();
      final data = UserDataModel.fromJson(response.data);
      return Right(data);
    } on AppException catch (e){
      return left(FailureMapper.map(e));
    }
  }
}