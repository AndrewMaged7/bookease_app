import 'package:bloc/bloc.dart';
import 'package:bookease/core/DI/dependancy_injection.dart';
import 'package:bookease/core/cache/cache.dart';
import 'package:bookease/core/observer/observer.dart';
import 'package:bookease/core/routes/routes_gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/routes/routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = MyBlocObserver();
  await HiveCacheHelper.init('appCache');
  configureDependencies();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final String? token = HiveCacheHelper.getData('token');

  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 870),
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          onGenerateRoute: RoutesGenerator.generateRoute,
          initialRoute: token == null || token!.isEmpty ? Routes.login : Routes.main,
        );
      },
    );
  }
}

// dart run build_runner build --force-jit