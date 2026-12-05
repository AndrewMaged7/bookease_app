import 'package:bloc/bloc.dart';
import 'package:bookease/features/bookings/data/models/availabilities_model.dart';
import 'package:bookease/features/bookings/data/models/confirm_model.dart';
import 'package:bookease/features/bookings/data/models/specialists_model.dart';
import 'package:bookease/features/bookings/domain/useCases/confirm_booking_use_case.dart';
import 'package:bookease/features/bookings/domain/useCases/get_availabilities_use_case.dart';
import 'package:bookease/features/bookings/domain/useCases/get_my_bookings_use_case.dart';
import 'package:bookease/features/bookings/domain/useCases/get_specialists_use_case.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
part 'bookings_state.dart';

@injectable
class BookingsCubit extends Cubit<DetailsState> {
  SpecialistsModel? specialistsModel;
  AvailabilitiesModel? availabilitiesModel;
  MyBookingsResponseModel? confirmBookingResponseModel;
  GetSpecialistsUseCase getSpecialistsUseCase;
  GetAvailabilitiesUseCase getAvailabilitiesUseCase;
  ConfirmBookingUseCase confirmBookingUseCase;
  GetMyBookingsUseCase getMyBookingsUseCase;

  String date = DateTime.now().toString().substring(0, 10);
  String timeLabel = "Not Selected";
  String time = "Not Selected";
  String initMyBooking = "upcoming";
  String serviceId = "";
  bool disableTimeSlot = false;

  int index = 0;
  BookingsCubit(
    this.getSpecialistsUseCase,
    this.getAvailabilitiesUseCase,
    this.confirmBookingUseCase,
    this.getMyBookingsUseCase,
  ) : super(DetailsInitial());

  Future<void> getAvailabilities({
    required String serviceId,
    required String date,
  }) async {
    emit(GetAvailabilitiesLoading());
    final specialistsResult = await getSpecialistsUseCase.call(
      serviceId: serviceId,
    );
    await specialistsResult.fold(
      (failure) async {
        emit(GetAvailabilitiesError(failure.message));
      },
      (specialists) async {
        specialistsModel = specialists;
        final specialistId = specialists.data?.first.sId;
        final availabilityResult = await getAvailabilitiesUseCase.call(
          date: date,
          specialistId: specialistId!,
        );
        availabilityResult.fold(
          (failure) {
            emit(GetAvailabilitiesError(failure.message));
          },
          (availabilities) {
            availabilitiesModel = availabilities;
            for (var slot in availabilities.data?.slots ?? []) {
              debugPrint(
                'Time: ${slot.time} | '
                'Label: ${slot.label} | '
                'isPast: ${slot.isPast} | '
                'isBooked: ${slot.isBooked}',
              );
            }
            emit(GetAvailabilitiesSuccess());
          },
        );
      },
    );
  }

  Future<void> confirmBooking({
    required String specialistId,
    required String serviceId,
    required String date,
    required String time,
    String? groupName,
  }) async {
    emit(ConfirmBookingLoading());
    final data = await confirmBookingUseCase.call(
      specialistId: specialistId,
      serviceId: serviceId,
      date: date,
      time: time,
    );
    return data.fold(
      (failure) {
        emit(ConfirmBookingError(failure.message));
      },
      (confirmBookingResponse) {
        confirmBookingResponseModel = confirmBookingResponse;
        emit(ConfirmBookingSuccess());
      },
    );
  }

  Future<void> setDate(String newDate) async {
    date = newDate;
    emit(DateChanged());
  }

  Future<void> setTime({
    required String newTime,
    required String newTimeLabel,
  }) async {
    time = newTime;
    timeLabel = newTimeLabel;
    emit(TimeChanged());
  }

  Future<void> selectMyBookings(String newInitMyBooking) async {
    emit(SelectMyBookingsLoading());
    initMyBooking = newInitMyBooking;
    final data = await getMyBookingsUseCase.call(groupName: newInitMyBooking);
    data.fold(
      (failure) {
        emit(SelectMyBookingsError(failure.message));
      },
      (confirmBookingResponse) {
        confirmBookingResponseModel = confirmBookingResponse;
        emit(SelectMyBookingsSuccess());
      },
    );
  }

  void isDisableTimeSlot() {
    disableTimeSlot = true;
    emit(DisableTimeSlot());
  }

}
