
import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:bookease/features/auth/data/models/auth_model.dart';
import 'package:bookease/features/auth/data/models/forgot_pass_model.dart';
import 'package:bookease/features/auth/data/models/vervecation_model.dart';
import 'package:bookease/features/auth/domain/useCases/forgot_pass_use_case.dart';
import 'package:bookease/features/auth/domain/useCases/login_use_case.dart';
import 'package:bookease/features/auth/domain/useCases/register_use_case.dart';
import 'package:bookease/features/auth/domain/useCases/reset_pass_use_case.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
part 'auth_state.dart';

@singleton
class AuthCubit extends Cubit<AuthState> {
  AuthModel? authModel;
  VerificationModel? verificationModel;
  ForgotPassModel? forgotPassModel;

  final RegisterUseCase registerUseCase;
  final LoginUseCase loginUseCase;
  final ForgotPassUseCase forgotPassUseCase;
  final ResetPasswordUseCase resetPasswordUseCase;

  bool isPassVisible = true;

  GlobalKey<FormState> registerFormKey = GlobalKey<FormState>();

  TextEditingController registerFullNameController =TextEditingController();

  TextEditingController registerEmailController =TextEditingController();

  TextEditingController registerPhoneController =TextEditingController();

  TextEditingController registerPasswordController =TextEditingController();

  GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();

  TextEditingController loginEmailController =TextEditingController();

  TextEditingController loginPasswordController =TextEditingController();

  TextEditingController forgetPassController =TextEditingController();

  TextEditingController newPassController =TextEditingController();

  TextEditingController confirmNewPassController =TextEditingController();

  Timer? timer;
  DateTime? deadline;

  final ValueNotifier<int> remainingSeconds = ValueNotifier<int>(60);

  AuthCubit(
    this.registerUseCase,
    this.loginUseCase,
    this.forgotPassUseCase,
    this.resetPasswordUseCase,
  ) : super(AuthInitial());

  void passVisible() {
    isPassVisible = !isPassVisible;
    emit(ChangePassVisibility());
  }

  void clearLoginCredentials() {
    loginEmailController.clear();
    loginPasswordController.clear();
    loginFormKey.currentState?.reset();
    registerEmailController.clear();
    registerPasswordController.clear();
    registerFullNameController.clear();
    registerPhoneController.clear();
    emit(AuthInitial());
  }

  Future<void> register({
    required String fullName,
    required String email,
    String? phone,
    required String password,
  }) async {
    emit(AuthLoading());
    final data = await registerUseCase.call(
      fullName: fullName,
      email: email,
      phone: phone,
      password: password,
    );
    data.fold(
      (failure) {
        emit(AuthError(failure.message));
      },
      (auth) {
        authModel = auth;
        emit(AuthSuccess());
      },
    );
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());
    final data = await loginUseCase.call(
      email: email,
      password: password,
    );
    data.fold(
      (failure) {
        emit(AuthError(failure.message));
      },
      (auth) {
        authModel = auth;
        emit(AuthSuccess());
      },
    );
  }

  void startOrResume({int seconds = 60}) {
    deadline ??= DateTime.now().add(
      Duration(seconds: seconds),
    );
    updateTimer();
  }

  void updateTimer() {
    timer?.cancel();
    void update() {
      if (deadline == null) return;
      final remaining = deadline!.difference(DateTime.now()).inSeconds;
      remainingSeconds.value = remaining > 0 ? remaining : 0;
      if (remaining <= 0) {
        timer?.cancel();
      }
    }
    update();
    if (remainingSeconds.value > 0) {
      timer = Timer.periodic(
        const Duration(seconds: 1),
        (_) => update(),
      );
    }
  }

  void restartTimer({int seconds = 60}) {
    deadline = DateTime.now().add(
      Duration(seconds: seconds),
    );

    updateTimer();
  }

  @override
  Future<void> close() {
    timer?.cancel();
    remainingSeconds.dispose();
    registerFullNameController.dispose();
    registerEmailController.dispose();
    registerPhoneController.dispose();
    registerPasswordController.dispose();
    loginEmailController.dispose();
    loginPasswordController.dispose();
    forgetPassController.dispose();
    newPassController.dispose();
    confirmNewPassController.dispose();
    return super.close();
  }

  Future<void> forgotPassword({required String email}) async {
    emit(ForgotPassLoading());
    final data = await forgotPassUseCase.call(email: email);
    data.fold(
      (failure) {
        emit(ForgotPassError(failure.message));
      },
      (forgot) {
        forgotPassModel = forgot;
        emit(ForgotPassSuccess());
      },
    );
  }

  Future<void> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    emit(AuthLoading());
    final data = await resetPasswordUseCase.call(
      email: email,
      code: code,
      newPassword: newPassword,
    );
    data.fold(
      (failure) {
        emit(AuthError(failure.message));
      },
      (verification) {
        verificationModel = verification;
        emit(ResetPassSuccess());
      },
    );
  }
}

