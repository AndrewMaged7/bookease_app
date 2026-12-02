import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/bookings/data/models/availabilities_model.dart';
import 'package:bookease/features/bookings/data/models/confirm_model.dart';
import 'package:bookease/features/bookings/data/models/specialists_model.dart';
import 'package:dartz/dartz.dart';

abstract class BookingsRepo {
  Future<Either<Failure,SpecialistsModel>> getSpecialists({required String serviceId});
  Future<Either<Failure,AvailabilitiesModel>> getAvailability({required String date, required String specialistId});
  Future<Either<Failure,MyBookingsResponseModel>> confirmBooking({required String specialistId,required String serviceId,required String date,required String time});
  Future<Either<Failure,MyBookingsResponseModel>> getMyBookings({required String groupName});
}