
import 'package:bookease/core/routes/routes.dart';
import 'package:bookease/features/auth/presentation/screens/forget_pass_screen.dart';
import 'package:bookease/features/auth/presentation/screens/login_screen.dart';
import 'package:bookease/features/auth/presentation/screens/new_pass_screen.dart';
import 'package:bookease/features/auth/presentation/screens/otp_screen.dart';
import 'package:bookease/features/auth/presentation/screens/register_screen.dart';
import 'package:bookease/features/bookings/presentation/screen/confirm_screen.dart';
import 'package:bookease/features/bookings/presentation/screen/bookings_screen.dart';
import 'package:bookease/features/bookings/presentation/screen/my_bookings_tab.dart';
import 'package:bookease/features/details/presentation/screens/details_screen.dart';
import 'package:bookease/features/home/presentation/screens/home_screen.dart';
import 'package:bookease/features/home/presentation/screens/my_favorites_screen.dart';
import 'package:bookease/features/main/presentation/screens/main_screen.dart';
import 'package:bookease/features/profile/presentation/screens/edit_profile_screen.dart';
import 'package:bookease/features/profile/presentation/screens/my_bookings_screen.dart';
import 'package:bookease/features/profile/presentation/screens/profile_screen.dart';
import 'package:bookease/features/search/presentation/screen/search_screen.dart';
import 'package:flutter/material.dart';

class RoutesGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.register:
        return MaterialPageRoute(builder: (_) => RegisterScreen());
      case Routes.login:
        return MaterialPageRoute(builder: (_) => LoginScreen());
      case Routes.forgetPass:
        return MaterialPageRoute(builder: (_) => ForgetPassScreen());
      case Routes.newPass:
        return MaterialPageRoute(builder: (_) => NewPassScreen());
      case Routes.otpScreen:
        return MaterialPageRoute(builder: (_) => OtpScreen());
      case Routes.main:
        return MaterialPageRoute(builder: (_) => MainScreen());
      case Routes.home:
        return MaterialPageRoute(builder: (_) => HomeScreen());
      case Routes.search:
        return MaterialPageRoute(builder: (_) => SearchScreen());
      case Routes.bookings:
        return MaterialPageRoute(builder: (_) =>  BookingsScreen(),settings: settings);
      case Routes.confirm:
        return MaterialPageRoute(builder: (_) => ConfirmScreen(),settings: settings);
      case Routes.myBookingsScreen:
        return MaterialPageRoute(builder: (_) => MyBookingsScreen());
      case Routes.profile:
        return MaterialPageRoute(builder: (_) => ProfileScreen());
      case Routes.editProfile:
        return MaterialPageRoute(builder: (_) => EditProfileScreen());
      case Routes.myBookingsTab:
        return MaterialPageRoute(builder: (_) => MyBookingsTab(),settings: settings);
      case Routes.details:
        return MaterialPageRoute(builder: (_) => DetailsScreen(),settings: settings);
      case Routes.favorites:
        return MaterialPageRoute(builder: (_) => MyFavoritesScreen());
      default:
        return MaterialPageRoute(builder: (_) => MainScreen());
    }
  }
}