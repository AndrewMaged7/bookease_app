
import 'package:bloc/bloc.dart';
import 'package:bookease/features/search/data/models/search_model.dart';
import 'package:bookease/features/search/domain/useCases/search_use_case.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

part 'search_state.dart';

@injectable
class SearchCubit extends Cubit<SearchState> {
  final SearchUseCase searchUseCase;
  SearchCubit(this.searchUseCase) : super(SearchInitial());
  SearchModel? searchModel;
  final TextEditingController searchController =
      TextEditingController();

  Future<void> searchServices({String? query}) async {
    final data = await searchUseCase.call(query: query);
    return data.fold((failure) {
      emit(SearchError(failure.message));
    }, (services) {
      searchModel = services;
      emit(SearchSuccess());
    }); }

  void onChanged(String value) {
    searchServices(query: value);
  }

  @override
  Future<void> close() {
    searchController.dispose();
    return super.close();
  }
}













// import 'package:bloc/bloc.dart';
// import 'package:bookease/features/search/data/models/search_model.dart';
// import 'package:bookease/features/search/domain/useCases/search_use_case.dart';
// import 'package:flutter/material.dart';
// import 'package:injectable/injectable.dart';
// import 'package:meta/meta.dart';
// part 'search_state.dart';

// @injectable
// class SearchCubit extends Cubit<SearchState> {
//   SearchCubit(this.searchUseCase) : super(SearchInitial());

//   SearchModel? searchModel;

//   SearchUseCase? searchUseCase;

//   TextEditingController searchController = TextEditingController();

//   Future<void> searchServices({String? query}) async {
//       final data = await searchUseCase?.call(query: query);
//       if(data == null) {
//         emit(SearchEmpty());
//       }
//       return data?.fold( (failure) {
//         emit(SearchError(failure.message));
//       }, (services) {
//         searchModel = services;
//         emit(SearchSuccess());
//       },);
//   }

//   void onChanged(String value) {
//     if (value.isEmpty) {
//       emit(SearchInitial());
//     } else {
//       searchServices(query: value);
//     }
//   }
// }
