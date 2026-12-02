import 'package:bookease/core/errors/exeptions.dart';
import 'package:bookease/core/errors/failure_mapper.dart';
import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/bookings/data/models/availabilities_model.dart';
import 'package:bookease/features/bookings/data/models/confirm_model.dart';
import 'package:bookease/features/bookings/data/models/specialists_model.dart';
import 'package:bookease/features/bookings/data/sources/bookings_data_source.dart';
import 'package:bookease/features/bookings/domain/repo/bookings_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: BookingsRepo)
class BookingsRepoImpl implements BookingsRepo {
  BookingsDataSource bookingsDataSource;
  BookingsRepoImpl(this.bookingsDataSource);

  @override
  Future<Either<Failure, SpecialistsModel>> getSpecialists({required String serviceId}) async {
    try {
      final response = await bookingsDataSource.getSpecialists(serviceId: serviceId);
      final data = SpecialistsModel.fromJson(response.data);
      return Right(data);
    } on AppException catch (e) {
      return Left(FailureMapper.map(e));
    }
  }

  @override
  Future<Either<Failure, AvailabilitiesModel>> getAvailability({required String date, required String specialistId}) async {
    try {
      final response = await bookingsDataSource.getAvailability(date: date, specialistId: specialistId);
      final data = AvailabilitiesModel.fromJson(response.data);
      return Right(data);
    } on AppException catch (e) {
      return Left(FailureMapper.map(e));
    }
  }

  @override
  Future<Either<Failure, MyBookingsResponseModel>> confirmBooking({required String specialistId,required String serviceId,required String date,required String time}) async {
    try {
      final response = await bookingsDataSource.confirmBooking(specialistId: specialistId, serviceId: serviceId , date: date , time: time);
      final data = MyBookingsResponseModel.fromJson(response.data);
      return Right(data);
    } on AppException catch (e) {
      return Left(FailureMapper.map(e));
    }
  }

  @override
  Future<Either<Failure, MyBookingsResponseModel>> getMyBookings({required String groupName}) async {
    try {
      final response = await bookingsDataSource.getMyBookings(groupName: groupName);
      final data = MyBookingsResponseModel.fromJson(response.data);
      return Right(data);
    } on AppException catch (e) {
      return Left(FailureMapper.map(e));
    }
  }

  
}