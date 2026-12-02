import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/bookings/data/models/availabilities_model.dart';
import 'package:bookease/features/bookings/domain/repo/bookings_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAvailabilitiesUseCase {
  final BookingsRepo detailsRepo;
  GetAvailabilitiesUseCase({required this.detailsRepo});

  Future<Either<Failure, AvailabilitiesModel>> call({required String date, required String specialistId}) {
    return detailsRepo.getAvailability(date: date, specialistId: specialistId);
  }
}