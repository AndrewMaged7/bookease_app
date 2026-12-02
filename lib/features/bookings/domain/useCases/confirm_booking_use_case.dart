import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/bookings/data/models/confirm_model.dart';
import 'package:bookease/features/bookings/domain/repo/bookings_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class ConfirmBookingUseCase {
  final BookingsRepo detailsRepo;
  ConfirmBookingUseCase(this.detailsRepo);

  Future<Either<Failure, MyBookingsResponseModel>> call({
    required String specialistId,
    required String serviceId,
    required String date,
    required String time,
  }) async {
    return await detailsRepo.confirmBooking(
      specialistId: specialistId,
      serviceId: serviceId,
      date: date,
      time: time,
    );
  }
}