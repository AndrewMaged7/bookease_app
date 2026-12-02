import 'package:bloc/bloc.dart';
import 'package:bookease/features/bookings/presentation/screen/my_bookings_tab.dart';
import 'package:bookease/features/home/presentation/screens/home_screen.dart';
import 'package:bookease/features/profile/presentation/screens/profile_screen.dart';
import 'package:bookease/features/search/presentation/screen/search_screen.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
part 'main_state.dart';

@injectable
class MainCubit extends Cubit<MainState> {
  MainCubit() : super(MainInitial());

  int currentIndex = 0;
  
  List<Widget> tabs = [
    HomeScreen(),
    MyBookingsTab(),
    SearchScreen(),
    ProfileScreen(),
  ];
  
  void changeTab(int index) {
    currentIndex = index;
    emit(MainChangeTab());
  }
}
