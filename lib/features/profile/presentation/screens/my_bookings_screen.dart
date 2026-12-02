import 'package:bookease/features/bookings/presentation/screen/my_bookings_tab.dart';
import 'package:flutter/material.dart';

class MyBookingsScreen extends StatelessWidget {
  const MyBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Column(
      children: [
        Expanded(child: MyBookingsTab()),
      ],
    ));
  }
}