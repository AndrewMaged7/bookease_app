import 'package:bookease/core/colors/app_colors.dart';
import 'package:bookease/core/fonts/app_fonts.dart';
import 'package:bookease/core/routes/routes.dart';
import 'package:bookease/features/bookings/presentation/cubit/bookongs_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyBookingsWidget extends StatelessWidget {
  final BookingsCubit cubit;
  const MyBookingsWidget({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BlocBuilder<BookingsCubit, DetailsState>(
        bloc: cubit..selectMyBookings(
          cubit.initMyBooking == "upcoming" ? "upcoming" : "past",
        ),
        builder: (context, state) {
          if (state is SelectMyBookingsLoading) {
            return Center(child: CircularProgressIndicator(color: AppColors.grey));
          } else if (state is SelectMyBookingsError) {
            return Center(child: Text(state.message));
          }
          return ListView.builder(
            itemCount: cubit.confirmBookingResponseModel?.data.length,
            itemBuilder: (context, index) {
              return Card(
                child: ListTile(
                  title: Text(cubit.confirmBookingResponseModel?.data[index].service?.name ?? 'Unknown Service Name',style: TextStyle(fontSize: AppFonts.title,fontWeight: FontWeight.bold),),
                  subtitle: Text(cubit.confirmBookingResponseModel?.data[index].service?.category ?? 'Unknown Service Category',style: TextStyle(fontSize: AppFonts.subTitle,fontWeight: FontWeight.bold),),
                  trailing: Icon(Icons.arrow_forward),
                  onTap: () {
                    Navigator.pushNamed(context, Routes.details, arguments: cubit.confirmBookingResponseModel?.data[index]);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
