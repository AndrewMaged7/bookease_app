import 'package:dio/dio.dart';

abstract class BookingsDataSource {
  Future<Response> getSpecialists({required String serviceId});
  Future<Response> getAvailability({required String date, required String specialistId});
  Future<Response> confirmBooking({required String specialistId,required String serviceId,required String date,required String time});
  Future<Response> getMyBookings({required String groupName});
}