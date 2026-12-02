import 'package:bookease/core/api/api_manager.dart';
import 'package:bookease/features/bookings/data/sources/bookings_data_source.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: BookingsDataSource)
class BookingsDataSourceImpl implements BookingsDataSource {
  ApiManager apiManager;
  BookingsDataSourceImpl(this.apiManager);
  @override
  Future<Response> getSpecialists({required String serviceId}) async {
    return await  apiManager.get(
      endPoint: apiManager.endPoints.specialists,
      queryParameters: {"serviceId": serviceId},
    );
  }

  @override
  Future<Response<dynamic>> getAvailability({required String date, required String specialistId}) async {
    return await apiManager.get(
      endPoint: apiManager.endPoints.availability,
      queryParameters: {"date": date, "specialistId": specialistId},
    );
  }

  @override
  Future<Response<dynamic>> confirmBooking({required String specialistId,required String serviceId,required String date,required String time}) async {
    return await apiManager.post(
      endPoint: apiManager.endPoints.bookings,
      data: {
        "specialistId": specialistId,
        "serviceId": serviceId,
        "date": date,
        "time": time,
        "paymentMethod": "cash",
      },
    );
  }

  @override
  Future<Response<dynamic>> getMyBookings({required String groupName}) async {
    return await apiManager.get(
      endPoint: apiManager.endPoints.bookings,
      queryParameters: {"group": groupName},
    );
  }
}