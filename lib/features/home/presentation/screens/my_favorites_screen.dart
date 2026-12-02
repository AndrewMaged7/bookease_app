import 'package:bookease/core/DI/dependancy_injection.dart';
import 'package:bookease/core/fonts/app_fonts.dart';
import 'package:bookease/features/home/presentation/cubit/home_cubit.dart';
import 'package:bookease/features/home/presentation/widgets/my_favorites_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyFavoritesScreen extends StatelessWidget {
  final HomeCubit cubit = getIt<HomeCubit>();
  MyFavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "My Favorites",
          style: TextStyle(
            fontSize: AppFonts.title,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            MyFavoritesWidget(cubit: cubit),
          ],
        ),
      ),
    );
  }
}
