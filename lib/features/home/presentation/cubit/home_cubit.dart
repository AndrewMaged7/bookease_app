import 'package:bloc/bloc.dart';
import 'package:bookease/features/home/data/models/categories_model.dart';
import 'package:bookease/features/home/data/models/delete_favorite_model.dart';
import 'package:bookease/features/home/data/models/favorite_modle.dart';
import 'package:bookease/features/home/data/models/services_model.dart';
import 'package:bookease/features/home/data/models/user_data_model.dart';
import 'package:bookease/features/home/domain/useCases/add_to_favorites_use_case.dart';
import 'package:bookease/features/home/domain/useCases/delete_favorite_use_case.dart';
import 'package:bookease/features/home/domain/useCases/get_categories_use_case.dart';
import 'package:bookease/features/home/domain/useCases/get_favorites_use_case.dart';
import 'package:bookease/features/home/domain/useCases/get_services_use_case.dart';
import 'package:bookease/features/home/domain/useCases/get_user_data_use_case.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
part 'home_state.dart';

@singleton
class HomeCubit extends Cubit<HomeState> {
  HomeCubit(
    this.getCategoriesUseCase,
    this.getServicesUseCase, 
    this.addToFavoritesUseCase, 
    this.getFavoritesUseCase,
    this.deleteFavoriteUseCase,
    this.getProfileUseCase
    ) : super(HomeInitial());

  int tabIndex = 0;
  String initQuery = "Auto";
  Set<String> favorites = {};

  GetCategoriesUseCase getCategoriesUseCase;
  GetServicesUseCase getServicesUseCase;
  AddToFavoritesUseCase addToFavoritesUseCase;
  GetFavoritesUseCase getFavoritesUseCase;
  DeleteFavoriteUseCase deleteFavoriteUseCase;
  GetUserDataUseCase getProfileUseCase;

  CategoriesModel? categoriesModel;
  ServicesModel? servicesModel;
  FavoritesModel? favoritesModel;
  DeleteFavoriteModel? deleteFavoriteModel;
  UserDataModel? userDataModel;

  Future<void> getCategories() async {
      emit(GetCategoriesLoading());
      final data = await getCategoriesUseCase.call();
      return data.fold( (failure) {
        emit(GetCategoriesError(failure.message));
      }, (categories) {
        categoriesModel = categories;
        emit(GetCategoriesSuccess());
      },);
  }

  Future<void> filterCategories({String? query}) async {
      emit(GetServicesLoading());
      final data = await getServicesUseCase.call(query: query);
      return data.fold( (failure) {
        emit(GetServicesError(failure.message));
      }, (services) {
        servicesModel = services;
        emit(GetServicesSuccess());
      },);
  }

  Future<void> searchServices({String? query}) async {
      final data = await getServicesUseCase.call(query: query);
      return data.fold( (failure) {
        emit(SearchError(failure.message));
      }, (services) {
        servicesModel = services;
        emit(SearchSuccess());
      },);
  }

  void chooseCategory(int index,{String? query}) async {
    tabIndex = index;
    initQuery = query ?? "Auto";
    await filterCategories(query: initQuery);
  }

  Future<void> addToFavorites(String id) async {
    emit(AddToFavoritesLoading());
  final data = await addToFavoritesUseCase.call(id);
  data.fold(
    (failure) {
      print("Error adding to favorites: ${failure.message}");
      emit(AddToFavoritesError(failure.message));
    },
    (_) {
      favorites = {...favorites, id};
      emit(AddToFavoritesSuccess());
    },
  );
}

  Future<void> getFavorites() async {
  emit(GetFavoritesLoading());
  final data = await getFavoritesUseCase.call();
  data.fold(
    (failure) {
      print("Error getting favorites: ${failure.message}");
      emit(GetFavoritesError(failure.message));
    },
    (favoritesData) {
      favoritesModel = favoritesData;
      favorites = favoritesData.data
              ?.map((item) => item.serviceId)
              .whereType<String>()
              .toSet() ??
          {};
      emit(GetFavoritesSuccess());
    },
  );
}
 
 Future<void> loadServices() async {
  emit(GetServicesLoading());
  await getFavorites();
  await filterCategories(query: initQuery);
}

 Future<void> deleteFavorite(String id) async {
  final oldList = favoritesModel?.data;
  final oldFavorites = favorites;
  favoritesModel?.data =
      oldList?.where((item) => item.serviceId != id).toList();
  favorites = favorites.difference({id});

  final data = await deleteFavoriteUseCase.call(id);
  data.fold(
    (failure) {
      print("Error deleting favorite: ${failure.message}");
      favoritesModel?.data = oldList; 
      favorites = oldFavorites;
      emit(DeleteFavoriteError(failure.message));
    },
    (_) => emit(DeleteFavoriteSuccess()),
  );
}

 Future<void> getProfile() async {
  final data = await getProfileUseCase.call();
  return data.fold((failure) {
    emit(GetProfileError(failure.message));
  }, (profile) {
    userDataModel = profile;
    emit(GetProfileSuccess());
  });
}
}