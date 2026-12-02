import 'dart:io';

import 'package:dio/dio.dart';

abstract class ProfileDataSource {
  Future<Response> getProfile();
  Future<Response> editProfile({String? fullName, String? phone, String? city, File? avatar});
}