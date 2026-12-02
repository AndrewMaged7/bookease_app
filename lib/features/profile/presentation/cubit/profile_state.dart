part of 'profile_cubit.dart';

@immutable
sealed class ProfileState {}

final class ProfileInitial extends ProfileState {}

    final class GetProfileLoading extends ProfileState {}
    final class GetProfileSuccess extends ProfileState {}
    final class GetProfileError extends ProfileState {
      final String message;
      GetProfileError(this.message);
    }
    
    final class EditProfileLoading extends ProfileState {}
    final class EditProfileSuccess extends ProfileState {}
    final class EditProfileError extends ProfileState {
      final String message;
      EditProfileError(this.message);
    }

    final class ProfileImagePicked extends ProfileState {}
