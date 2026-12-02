import 'package:bookease/core/DI/dependancy_injection.dart';
import 'package:bookease/features/main/presentation/cubit/main_cubit.dart';
import 'package:bookease/features/main/presentation/widgets/bottom_nav_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainScreen extends StatelessWidget {

  MainScreen({super.key});

  final MainCubit mainCubit = getIt<MainCubit>();

  @override
  Widget build(BuildContext context) {
    final int tapIndex =
        (ModalRoute.of(context)?.settings.arguments as int?) ?? 0;

    mainCubit.currentIndex = tapIndex;

    return BlocBuilder<MainCubit, MainState>(
      bloc: mainCubit,
      builder: (context, state) {
        return Scaffold(
          bottomNavigationBar: BottomNavBar(
            mainCubit: mainCubit,
          ),
          body: mainCubit.tabs[mainCubit.currentIndex],
        );
      },
    );
  }
}