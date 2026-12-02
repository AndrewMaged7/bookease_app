part of 'auth_cubit.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class ChangePassVisibility extends AuthState {}

final class ForgotPassLoading extends AuthState {}
final class ForgotPassSuccess extends AuthState {}
final class ForgotPassError extends AuthState {
  final String message;
  ForgotPassError(this.message);
}

final class ResetPassSuccess extends AuthState {}

final class AuthLoading extends AuthState {}
final class AuthSuccess extends AuthState {}
final class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}
