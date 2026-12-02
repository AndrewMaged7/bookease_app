import 'package:bookease/core/DI/dependancy_injection.dart';
import 'package:bookease/core/routes/routes.dart';
import 'package:bookease/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:bookease/features/auth/presentation/widgets/opt_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});
  @override
  State<OtpScreen> createState() => _OtpScreenState();
}
class _OtpScreenState extends State<OtpScreen> {
  final AuthCubit authCubit = getIt<AuthCubit>();
  @override
  void initState() {
    super.initState();
    authCubit.startOrResume(seconds: 60);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 80.h,),
            OtpWidget(
              length: 6,
              authCubit: authCubit,
              onCompleted: (code) {
                if(authCubit.forgotPassModel!.otp == code) {
                  Navigator.pushNamed(context, Routes.newPass);
                }
                else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Invalid OTP. Please try again.")),
                  );
                }
              },
              onResend: () async {
                debugPrint("Resending OTP...");return true;
              },
            ),
          ],
        ),
      ),
    );
  }
}
