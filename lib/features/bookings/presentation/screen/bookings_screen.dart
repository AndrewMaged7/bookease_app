import 'package:bookease/core/DI/dependancy_injection.dart';
import 'package:bookease/core/colors/app_colors.dart';
import 'package:bookease/core/fonts/app_fonts.dart';
import 'package:bookease/core/routes/routes.dart';
import 'package:bookease/core/widgets/custom_btn.dart';
import 'package:bookease/features/bookings/presentation/cubit/bookongs_cubit.dart';
import 'package:bookease/features/bookings/presentation/widgets/available_time_widget.dart';
import 'package:bookease/features/bookings/presentation/widgets/calender_widget.dart';
import 'package:bookease/features/bookings/presentation/widgets/bookings_header_widget.dart';
import 'package:bookease/features/bookings/presentation/widgets/reservation_summary_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BookingsScreen extends StatelessWidget {
  final BookingsCubit cubit = getIt<BookingsCubit>();
  BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dynamic serviceData = ModalRoute.of(context)?.settings.arguments;
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BookingsHeaderWidget(
                imgUrl: "${serviceData?.image}",
                category: "${serviceData?.category}",
                rate: "${serviceData.rating}",
                name: "${serviceData?.name}",
                duration: "${serviceData.durationMinutes} min",
                price: "${serviceData?.price} EGP",
              ),
              SizedBox(height: 20.h),
              InkWell(
                onTap: () {
                  CalenderWidget.show(
                    context: context,
                    cubit: cubit,
                    serviceId: "${serviceData?.id}",
                  );
                },
                child: Row(
                  children: [
                    Text(
                      "Select Date",
                      style: TextStyle(
                        fontSize: AppFonts.title,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    BlocBuilder<BookingsCubit, DetailsState>(
                      bloc: cubit,
                      builder: (context, state) {
                        return Text(
                          cubit.date,
                          style: TextStyle(
                            fontSize: AppFonts.title,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                "Available Times",
                style: TextStyle(
                  fontSize: AppFonts.title,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10.h),
              BlocBuilder<BookingsCubit, DetailsState>(
                bloc: cubit
                  ..getAvailabilities(
                    serviceId: "${serviceData?.id}",
                    date: DateTime.now().toString().substring(0, 10),
                  ),
                builder: (context, state) {
                  if (state is GetAvailabilitiesLoading) {
                    return const Center(
                      child: CircularProgressIndicator(color: AppColors.grey),
                    );
                  } else if (state is GetAvailabilitiesError) {
                    return Center(child: Text(state.message));
                  }
                  return SizedBox(
                    height: 100.h,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount:
                          cubit.availabilitiesModel?.data?.slots?.length ?? 0,
                      itemBuilder: (context, index) {
                        final slot =
                            cubit.availabilitiesModel!.data!.slots![index];
                        final bool isPast = slot.isPast == true;
                        final bool isUnavailable =
                            isPast || slot.isBooked == true;
                        final bool isSelected =
                            !isUnavailable && cubit.time == "${slot.time}";

                        return InkWell(
                          onTap: isUnavailable
                              ? null
                              : () {
                                  cubit.setTime(
                                    newTime: "${slot.time}",
                                    newTimeLabel: "${slot.label}",
                                  );
                                },
                          child: AvailableTimeWidget(
                            cubit: cubit,
                            serviceId: "${serviceData?.id}",
                            label: "${slot.label}",
                            status: isPast
                                ? "Past"
                                : slot.isBooked == true || cubit.disableTimeSlot == true
                                ? "Booked"
                                : isSelected
                                ? "Selected"
                                : "Book Now",
                            backgroundColor: isUnavailable
                                ? AppColors.red
                                : isSelected
                                ? AppColors.selected
                                : AppColors.grey,
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
              SizedBox(height: 20.h),
              ReservationSummaryWidget(
                cubit: cubit,
                price: "${serviceData?.price}",
              ),
              SizedBox(height: 50.h),
              BlocConsumer<BookingsCubit, DetailsState>(
                bloc: cubit,
                listener: (context, state) {
                  if (state is ConfirmBookingSuccess) {
                    Navigator.pushNamed(context, Routes.confirm);
                  }
                },
                builder: (context, state) {
                  if (state is ConfirmBookingLoading) {
                    return const Center(
                      child: CircularProgressIndicator(color: AppColors.grey),
                    );
                  } else if (state is ConfirmBookingError) {
                    return Center(
                      child: Text(
                        state.message,
                        style: TextStyle(fontSize: AppFonts.title),
                      ),
                    );
                  }
                  return CustomButton(
                    onClick: () {
                      cubit.isDisableTimeSlot();
                      cubit.confirmBooking(
                        specialistId:
                            "${cubit.specialistsModel?.data?.first.sId}",
                        serviceId: "${serviceData?.id}",
                        date: cubit.date,
                        time: cubit.time,
                      );
                    },
                    height: 50.h,
                    width: double.infinity,
                    borderRadius: 15.r,
                    label: 'Confirm Booking',
                    color: AppColors.black,
                    textColor: Colors.white,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
