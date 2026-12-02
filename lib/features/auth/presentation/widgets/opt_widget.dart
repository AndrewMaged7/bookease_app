
import 'package:bookease/core/colors/app_colors.dart';
import 'package:bookease/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OtpWidget extends StatefulWidget {
  final int length;
  final AuthCubit authCubit;
  final ValueChanged<String>? onCompleted;
  final Future<bool> Function()? onResend;

  const OtpWidget({
    super.key,
    this.length = 4,
    required this.authCubit,
    this.onCompleted,
    this.onResend,
  });

  @override
  State<OtpWidget> createState() => _OtpWidgetState();
}

class _OtpWidgetState extends State<OtpWidget> {
  late final List<TextEditingController> controllers;
  late final List<FocusNode> focusNodes;
  bool isResending = false;
  @override
  void initState() {
    super.initState();
    controllers = List.generate(
      widget.length,
      (_) => TextEditingController(),
    );
    focusNodes = List.generate(
      widget.length,
      (_) => FocusNode(),
    );
  }
  void onChanged(String value, int index) {
    if (value.isNotEmpty) {
      if (index < widget.length - 1) {
        focusNodes[index + 1].requestFocus();
      } else {
        focusNodes[index].unfocus();
      }
    } else if (index > 0) {
      focusNodes[index - 1].requestFocus();
    }
    final code = controllers.map((e) => e.text).join();
    if (code.length == widget.length &&
        !controllers.any((e) => e.text.isEmpty)) {
      widget.onCompleted?.call(code);
    }
  }
  Future<void> resendCode() async {
    if (widget.authCubit.remainingSeconds.value > 0 ||
        isResending) {
      return;
    }
    setState(() {
      isResending = true;
    });
    try {
      final success = await widget.onResend?.call() ?? false;
      if (!mounted) return;
      if (success) {
        widget.authCubit.restartTimer();
        for (final controller in controllers) {
          controller.clear();
        }
        focusNodes.first.requestFocus();
      }
    } catch (e) {
      debugPrint('Resend OTP Error: $e');
    } finally {
      if (mounted) {
        setState(() {
          isResending = false;
        });
      }
    }
  }
  @override
  void dispose() {
    for (final controller in controllers) {
      controller.dispose();
    }
    for (final node in focusNodes) {
      node.dispose();
    }
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(widget.length, (index) {
            return SizedBox(
              width: 45.w,
              height: 60.h,
              child: TextField(
                controller: controllers[index],
                focusNode: focusNodes[index],
                cursorColor: AppColors.blue,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                maxLength: 1,
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(1),
                ],
                decoration: InputDecoration(
                  counterText: '',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.r),
                    borderSide: BorderSide(
                      color: AppColors.black,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.r),
                    borderSide: BorderSide(
                      color: AppColors.blue,
                      width: 2.w,
                    ),
                  ),
                ),
                onChanged: (value) => onChanged(value, index),
              ),
            );
          }),
        ),
        SizedBox(height: 20.h),
        ValueListenableBuilder<int>(
          valueListenable: widget.authCubit.remainingSeconds,
          builder: (context, remainingSeconds, child) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Didn't receive the code? ",
                  style: TextStyle(fontSize: 14.sp),
                ),
                TextButton(
                  onPressed: remainingSeconds == 0 && !isResending
                      ? resendCode
                      : null,
                  child: Text(
                    isResending
                        ? "Sending..."
                        : remainingSeconds == 0
                            ? "Resend Code"
                            : "Resend in ${remainingSeconds}s",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: remainingSeconds == 0 && !isResending
                          ? AppColors.blue
                          : AppColors.grey,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
