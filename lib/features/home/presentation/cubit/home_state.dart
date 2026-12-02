part of 'home_cubit.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}

final class GetCategoriesLoading extends HomeState {}
final class GetCategoriesSuccess extends HomeState {}
final class GetCategoriesError extends HomeState {
  final String message;
  GetCategoriesError(this.message);
}

final class GetTopRateLoading extends HomeState {}
final class GetTopRateSuccess extends HomeState {}
final class GetTopRateError extends HomeState {
  final String message;
  GetTopRateError(this.message);
}

final class GetServicesLoading extends HomeState {}
final class GetServicesSuccess extends HomeState {}
final class GetServicesError extends HomeState {
  final String message;
  GetServicesError(this.message);
}

final class SearchEmpty extends HomeState {}
final class SearchSuccess extends HomeState {}
final class SearchError extends HomeState {
  final String message;
  SearchError(this.message);
}

final class AddToFavoritesLoading extends HomeState {}
final class AddToFavoritesSuccess extends HomeState {}
final class AddToFavoritesError extends HomeState {
  final String message;
  AddToFavoritesError(this.message);
}


final class GetFavoritesLoading extends HomeState {}
final class GetFavoritesEmpty extends HomeState {}
final class GetFavoritesSuccess extends HomeState {}
final class GetFavoritesError extends HomeState {
  final String message;
  GetFavoritesError(this.message);
}
final class DeleteFavoriteLoading extends HomeState {}
final class DeleteFavoriteSuccess extends HomeState {}
final class DeleteFavoriteError extends HomeState {
  final String message;
  DeleteFavoriteError(this.message);
}

final class GetProfileLoading extends HomeState {}
final class GetProfileSuccess extends HomeState {}
final class GetProfileError extends HomeState {
  final String message;
  GetProfileError(this.message);
}


final class ChangeTabIndex extends HomeState {}
final class FavoritesChanged extends HomeState {}
