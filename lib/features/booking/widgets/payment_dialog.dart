import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/booking_model.dart';
import '../providers/booking_provider.dart';

class PaymentDialog
    extends StatefulWidget {

  final BookingModel booking;

  const PaymentDialog({

    super.key,

    required this.booking,
  });

  @override
  State<PaymentDialog>
      createState() =>
          _PaymentDialogState();
}

class _PaymentDialogState
    extends State<PaymentDialog> {

  ////////////////////////////////////////////////////////////
  /// CONTROLLERS

  final amountController =
      TextEditingController();

  String paymentMethod =
      "Cash";

  bool loading = false;

  ////////////////////////////////////////////////////////////
  /// INIT

  @override
  void initState() {

    super.initState();

    amountController.text =

        widget.booking.amount
            .toStringAsFixed(0);
  }

  ////////////////////////////////////////////////////////////
  /// SAVE

  Future<void> collect() async {

    final amount = double.tryParse(
      amountController.text.trim(),
    );

    if (amount == null) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          content: Text(
            "Enter valid amount",
          ),
        ),
      );

      return;
    }

    setState(() {
      loading = true;
    });

    try {

      await context
          .read<BookingProvider>()
          .collectPayment(

        bookingId:
            widget.booking.id,

        paidAmount: amount,

        method: paymentMethod,
      );

      if (context.mounted) {

        Navigator.pop(context);

        ScaffoldMessenger.of(
                context)
            .showSnackBar(

          const SnackBar(

            content: Text(
              "Payment collected successfully",
            ),
          ),
        );
      }

    } catch (e) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(

          content: Text(
            "Payment failed: $e",
          ),
        ),
      );

    } finally {

      if (mounted) {

        setState(() {
          loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {

    return Dialog(

      shape:
          RoundedRectangleBorder(

        borderRadius:
            BorderRadius.circular(
          24,
        ),
      ),

      child: Container(

        width: 420,

        padding:
            const EdgeInsets.all(
          24,
        ),

        child: Column(

          mainAxisSize:
              MainAxisSize.min,

          crossAxisAlignment:
              CrossAxisAlignment
                  .start,

          children: [

            ////////////////////////////////////////////////////
            /// HEADER

            Row(

              children: [

                Container(

                  width: 52,
                  height: 52,

                  decoration:
                      BoxDecoration(

                    color: Colors
                        .green
                        .shade50,

                    borderRadius:
                        BorderRadius
                            .circular(
                      14,
                    ),
                  ),

                  child: Icon(

                    Icons.payments,

                    color:
                        Colors.green
                            .shade700,
                  ),
                ),

                const SizedBox(width: 16),

                const Expanded(

                  child: Column(

                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                    children: [

                      Text(

                        "Collect Payment",

                        style: TextStyle(

                          fontSize: 22,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 4),

                      Text(
                        "Update booking payment",
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            ////////////////////////////////////////////////////
            /// BOOKING ID

            _info(

              "Booking ID",

              widget.booking
                  .bookingId,
            ),

            _info(

              "Patient",

              widget.booking
                  .patientName,
            ),

            _info(

              "Total Amount",

              "₹${widget.booking.amount.toStringAsFixed(0)}",
            ),

            const SizedBox(height: 20),

            ////////////////////////////////////////////////////
            /// AMOUNT

            TextField(

              controller:
                  amountController,

              keyboardType:
                  TextInputType.number,

              decoration:
                  InputDecoration(

                labelText:
                    "Paid Amount",

                prefixText: "₹ ",

                border:
                    OutlineInputBorder(

                  borderRadius:
                      BorderRadius
                          .circular(
                    14,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            ////////////////////////////////////////////////////
            /// METHOD

            DropdownButtonFormField<
                String>(

              value: paymentMethod,

              decoration:
                  InputDecoration(

                labelText:
                    "Payment Method",

                border:
                    OutlineInputBorder(

                  borderRadius:
                      BorderRadius
                          .circular(
                    14,
                  ),
                ),
              ),

              items: [

                "Cash",

                "UPI",

                "Card",

                "Bank Transfer",
              ].map((e) {

                return DropdownMenuItem(

                  value: e,

                  child: Text(e),
                );
              }).toList(),

              onChanged: (v) {

                setState(() {
                  paymentMethod =
                      v!;
                });
              },
            ),

            const SizedBox(height: 30),

            ////////////////////////////////////////////////////
            /// ACTIONS

            Row(

              children: [

                //////////////////////////////////////////////////
                /// CANCEL

                Expanded(

                  child:
                      OutlinedButton(

                    style:
                        OutlinedButton
                            .styleFrom(

                      padding:
                          const EdgeInsets
                              .symmetric(
                        vertical: 16,
                      ),
                    ),

                    onPressed: loading

                        ? null

                        : () {

                            Navigator.pop(
                                context);
                          },

                    child: const Text(
                      "Cancel",
                    ),
                  ),
                ),

                const SizedBox(width: 16),

                //////////////////////////////////////////////////
                /// SAVE

                Expanded(

                  child:
                      ElevatedButton(

                    style:
                        ElevatedButton
                            .styleFrom(

                      backgroundColor:
                          Colors.green,

                      foregroundColor:
                          Colors.white,

                      padding:
                          const EdgeInsets
                              .symmetric(
                        vertical: 16,
                      ),
                    ),

                    onPressed: loading
                        ? null
                        : collect,

                    child: loading

                        ? const SizedBox(

                            width: 18,
                            height: 18,

                            child:
                                CircularProgressIndicator(
                              strokeWidth: 2,
                              color:
                                  Colors.white,
                            ),
                          )

                        : const Text(
                            "Collect",
                          ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// INFO

  Widget _info(
    String label,
    String value,
  ) {

    return Padding(

      padding:
          const EdgeInsets.only(
        bottom: 10,
      ),

      child: Row(

        children: [

          SizedBox(

            width: 120,

            child: Text(

              label,

              style: TextStyle(

                color:
                    Colors.grey.shade700,
              ),
            ),
          ),

          Expanded(

            child: Text(

              value,

              style: const TextStyle(

                fontWeight:
                    FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}