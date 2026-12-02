import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/bookings/data/models/specialists_model.dart';
import 'package:bookease/features/bookings/domain/repo/bookings_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetSpecialistsUseCase {
  final BookingsRepo bookingsRepo;
  GetSpecialistsUseCase(this.bookingsRepo);

  Future<Either<Failure, SpecialistsModel>> call({required String serviceId}) async {
    return await bookingsRepo.getSpecialists(serviceId: serviceId);
  }
}