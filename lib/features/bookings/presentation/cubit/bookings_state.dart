part of 'bookongs_cubit.dart';

@immutable
sealed class DetailsState {}

final class DetailsInitial extends DetailsState {}

final class GetSpecialistsLoading extends DetailsState {}
final class GetSpecialistsSuccess extends DetailsState {}
final class GetSpecialistsError extends DetailsState {
  final String message;
  GetSpecialistsError(this.message);
}

final class GetAvailabilitiesLoading extends DetailsState {}
final class GetAvailabilitiesSuccess extends DetailsState {}
final class GetAvailabilitiesError extends DetailsState {
  final String message;
  GetAvailabilitiesError(this.message);
}

final class ConfirmBookingLoading extends DetailsState {}
final class ConfirmBookingSuccess extends DetailsState {}
final class ConfirmBookingError extends DetailsState {
  final String message;
  ConfirmBookingError(this.message);
}

final class SelectMyBookingsLoading extends DetailsState {}
final class SelectMyBookingsSuccess extends DetailsState {}
final class SelectMyBookingsError extends DetailsState {
  final String message;
  SelectMyBookingsError(this.message);
}

final class DateChanged extends DetailsState {}
final class TimeChanged extends DetailsState {}
final class DisableTimeSlot extends DetailsState {}

