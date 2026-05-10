import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controller/booking_controller.dart';
import '../models/booking_model.dart';

import '../widgets/booking_form.dart';

class CreateBookingScreen
    extends StatelessWidget {

  const CreateBookingScreen({
    super.key,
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

              title: const Text(
                "Create Booking",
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

                    loading:
                        ctrl.loading,

                    //////////////////////////////////////////////////
                    /// SUBMIT

                    onSubmit: (
                      data,
                    ) async {

                      //////////////////////////////////////////////////
                      /// MODEL

                      final booking =
                          BookingModel
                              .empty()
                              .copyWith(

                        patientName:
                            data[
                                "patientName"],

                        mobile:
                            data[
                                "mobile"],

                        gender:
                            data[
                                "gender"],

                        age: data["age"],

                        address:
                            data[
                                "address"],

                        village:
                            data[
                                "village"],

                        district:
                            data[
                                "district"],

                        state:
                            data[
                                "state"],

                        pincode:
                            data[
                                "pincode"],

                        amount:
                            data[
                                "amount"],

                        notes:
                            data[
                                "notes"],

                        tests:
                            List<String>.from(
                          data["tests"],
                        ),

                        isUrgent:
                            data[
                                "isUrgent"],

                        isHomeCollection:
                            data[
                              "isHomeCollection",
                            ],

                        status:
                            BookingStatus
                                .pending,

                        paymentStatus:
                            PaymentStatus
                                .unpaid,

                        createdBy:
                            "ADMIN",
                      );

                      //////////////////////////////////////////////////
                      /// CREATE

                      await ctrl
                          .createBooking(
                        booking,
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
                            "Booking created successfully",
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