import 'dart:io';

import 'package:bookease/core/api/api_manager.dart';
import 'package:bookease/features/profile/data/sources/profile_data_source.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProfileDataSource)
class ProfileDataSourceImpl implements ProfileDataSource {
  ApiManager apiManager;
  ProfileDataSourceImpl(this.apiManager);
  @override
  Future<Response> getProfile() async {
    return await apiManager.get(
      endPoint: apiManager.endPoints.profile,
    );
  }

  @override
Future<Response<dynamic>> editProfile({String? fullName, String? phone, String? city, File? avatar}) async {
  final map = {
  if (fullName != null && fullName.isNotEmpty) 'fullName': fullName,
  if (phone != null && phone.isNotEmpty) 'phone': phone,
  if (city != null && city.isNotEmpty) 'city': city,
};

return await apiManager.patch(
  endPoint: apiManager.endPoints.profile,
  data: avatar == null
      ? map
      : FormData.fromMap({
          ...map,
          'avatar': await MultipartFile.fromFile(
            avatar.path,
            filename: avatar.path.split('/').last,
          ),
        }),
);
}
}