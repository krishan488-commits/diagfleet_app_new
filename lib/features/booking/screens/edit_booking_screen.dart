import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controller/booking_controller.dart';
import '../models/booking_model.dart';

import '../widgets/booking_form.dart';

class EditBookingScreen
    extends StatelessWidget {

  final BookingModel booking;

  const EditBookingScreen({

    super.key,

    required this.booking,
  });

  @override
  Widget build(BuildContext context) {

    return ChangeNotifierProvider(

      create: (_) =>
          BookingController(),

      child:
          Consumer<BookingController>(

        builder:
            (context, ctrl, _) {

          return Scaffold(

            backgroundColor:
                Colors.grey.shade100,

            appBar: AppBar(

              elevation: 0,

              backgroundColor:
                  Colors.white,

              foregroundColor:
                  Colors.black,

              title: Text(
                "Edit ${booking.bookingId}",
              ),
            ),

            ////////////////////////////////////////////////////
            /// BODY

            body: Center(

              child: Container(

                width: 900,

                margin:
                    const EdgeInsets.all(
                  24,
                ),

                padding:
                    const EdgeInsets.all(
                  24,
                ),

                decoration:
                    BoxDecoration(

                  color: Colors.white,

                  borderRadius:
                      BorderRadius
                          .circular(
                    20,
                  ),

                  boxShadow: [

                    BoxShadow(

                      color: Colors
                          .black
                          .withOpacity(
                        0.05,
                      ),

                      blurRadius: 14,

                      offset:
                          const Offset(
                        0,
                        6,
                      ),
                    ),
                  ],
                ),

                child:
                    SingleChildScrollView(

                  child: BookingForm(

                    booking: booking,

                    loading:
                        ctrl.loading,

                    //////////////////////////////////////////////////
                    /// UPDATE

                    onSubmit: (
                      data,
                    ) async {

                      await ctrl
                          .updateBooking(

                        bookingId:
                            booking.id,

                        data: {

                          "patientName":
                              data[
                                  "patientName"],

                          "mobile":
                              data[
                                  "mobile"],

                          "gender":
                              data[
                                  "gender"],

                          "age":
                              data[
                                  "age"],

                          "address":
                              data[
                                  "address"],

                          "village":
                              data[
                                  "village"],

                          "district":
                              data[
                                  "district"],

                          "state":
                              data[
                                  "state"],

                          "pincode":
                              data[
                                  "pincode"],

                          "amount":
                              data[
                                  "amount"],

                          "notes":
                              data[
                                  "notes"],

                          "tests":
                              data[
                                  "tests"],

                          "isUrgent":
                              data[
                                  "isUrgent"],

                          "isHomeCollection":
                              data[
                                "isHomeCollection",
                              ],
                        },
                      );

                      //////////////////////////////////////////////////
                      /// SUCCESS

                      if (!context
                          .mounted) {

                        return;
                      }

                      ScaffoldMessenger.of(
                              context)
                          .showSnackBar(

                        const SnackBar(

                          content: Text(
                            "Booking updated successfully",
                          ),
                        ),
                      );

                      Navigator.pop(
                        context,
                      );
                    },
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}