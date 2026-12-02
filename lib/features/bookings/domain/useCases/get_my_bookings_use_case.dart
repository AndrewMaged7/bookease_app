import 'package:bookease/core/errors/failures.dart';
import 'package:bookease/features/bookings/data/models/confirm_model.dart';
import 'package:bookease/features/bookings/domain/repo/bookings_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetMyBookingsUseCase {
    BookingsRepo bookingsRepo;
    GetMyBookingsUseCase(this.bookingsRepo);

    Future<Either<Failure, MyBookingsResponseModel>> call({required String groupName}) {
        return bookingsRepo.getMyBookings(groupName: groupName);
    }
}