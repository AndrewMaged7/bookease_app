
import 'package:bookease/core/colors/app_colors.dart';
import 'package:bookease/features/bookings/presentation/cubit/bookongs_cubit.dart';
import 'package:flutter/material.dart';

class CalenderWidget {
  static void show({
    required BuildContext context,
    required BookingsCubit cubit,
    required String serviceId,
  }) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text("Select Date"),
          contentPadding: const EdgeInsets.all(8),
          content: SizedBox(
            width: 350,
            child: Theme(
              data: Theme.of(context).copyWith(
                colorScheme: const ColorScheme.light(
                  primary: AppColors.grey,
                  onPrimary: Colors.white,
                  onSurface: AppColors.black,
                ),
              ),
              child: CalendarDatePicker(
                initialDate: DateTime.now(),
                firstDate: DateTime.now().subtract(
                  const Duration(days: 365 * 100),
                ),
                lastDate: DateTime.now().add(
                  const Duration(days: 365 * 10),
                ),
                onDateChanged: (DateTime date) async {
                  await cubit.setDate(date.toString().substring(0, 10));
                  cubit.getAvailabilities(
                    serviceId: serviceId,
                    date: cubit.date,
                  );
                  Navigator.pop(dialogContext);
                },
              ),
            ),
          ),
        );
      },
    );
  }
}










// import 'package:bookease/core/colors/app_colors.dart';
// import 'package:bookease/features/details/presentation/cubit/details_cubit.dart';
// import 'package:flutter/material.dart';

// class CalenderWidget extends StatelessWidget {
//   final DetailsCubit cubit;
//   final String serviceId;
//   const CalenderWidget({super.key, required this.cubit, required this.serviceId});

//   @override
//   Widget build(BuildContext context) {
//     return Theme(
//       data: Theme.of(context).copyWith(
//         colorScheme: const ColorScheme.light(
//           primary: AppColors.grey,
//           onPrimary: Colors.white,
//           onSurface: AppColors.black,
//         ),
//       ),
//       child: CalendarDatePicker(
//         initialDate: DateTime.now(),
//         firstDate: DateTime.now().subtract(Duration(days: 365 * 100)),
//         lastDate: DateTime.now().add(Duration(days: 365 * 10)),
//         onDateChanged: (DateTime date) {
//           print("Selected date: $date");
//           cubit.getAvailabilities(serviceId: serviceId, date: date.toString().substring(0, 10));
//         },
//       ),
//     );
//   }
// }
