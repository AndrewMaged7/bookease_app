import 'package:injectable/injectable.dart';

@injectable
class EndPoints {
  String baseUrl = 'https://bookease-backend-project.vercel.app/api/';
  final String register = "auth/register";
  final String login = "auth/login";
  final String forgotPassword = "auth/forgot-password";
  final String resetPassword = "auth/reset-password";
  final String topRate = "home";
  final String categories = "categories";
  final String services = "services";
  final String specialists = "specialists"; 
  final String availability = "availability";
  final String bookings = "bookings";
  final String profile = "profile";
  final String favorites = "favorites";
}