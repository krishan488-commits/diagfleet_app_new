import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BookingPaymentCard
    extends StatelessWidget {

  final double totalAmount;

  final double paidAmount;

  final double dueAmount;

  final String paymentStatus;

  final String paymentMethod;

  final DateTime? paidAt;

  final VoidCallback? onCollect;

  final VoidCallback? onInvoice;

  const BookingPaymentCard({

    super.key,

    required this.totalAmount,

    required this.paidAmount,

    required this.dueAmount,

    required this.paymentStatus,

    required this.paymentMethod,

    this.paidAt,

    this.onCollect,

    this.onInvoice,
  });

  @override
  Widget build(BuildContext context) {

    final fullyPaid =
        dueAmount <= 0;

    return Container(

      width: double.infinity,

      padding:
          const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
            BorderRadius.circular(
          18,
        ),

        border: Border.all(
          color:
              Colors.grey.shade200,
        ),

        boxShadow: [

          BoxShadow(

            color: Colors.black
                .withOpacity(0.03),

            blurRadius: 10,

            offset:
                const Offset(0, 4),
          ),
        ],
      ),

      child: Column(

        crossAxisAlignment:
            CrossAxisAlignment
                .start,

        children: [

          //////////////////////////////////////////////////////
          /// HEADER

          Row(

            children: [

              const Expanded(

                child: Text(

                  "Payment Details",

                  style: TextStyle(

                    fontSize: 18,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),

              //////////////////////////////////////////////////
              /// STATUS CHIP

              Container(

                padding:
                    const EdgeInsets
                        .symmetric(

                  horizontal: 12,

                  vertical: 6,
                ),

                decoration:
                    BoxDecoration(

                  color: fullyPaid

                      ? Colors.green
                          .shade50

                      : Colors.orange
                          .shade50,

                  borderRadius:
                      BorderRadius
                          .circular(
                    30,
                  ),
                ),

                child: Text(

                  fullyPaid

                      ? "Paid"

                      : "Pending",

                  style: TextStyle(

                    color: fullyPaid

                        ? Colors.green
                            .shade700

                        : Colors.orange
                            .shade700,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          //////////////////////////////////////////////////////
          /// SUMMARY

          Row(

            children: [

              Expanded(

                child: _amountCard(

                  title:
                      "Total Amount",

                  value:
                      totalAmount,

                  color: Colors.blue,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(

                child: _amountCard(

                  title:
                      "Paid Amount",

                  value:
                      paidAmount,

                  color: Colors.green,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(

                child: _amountCard(

                  title:
                      "Due Amount",

                  value:
                      dueAmount,

                  color: Colors.red,
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          //////////////////////////////////////////////////////
          /// DETAILS

          _info(
            "Payment Status",
            paymentStatus,
          ),

          _info(
            "Payment Method",
            paymentMethod,
          ),

          _info(

            "Paid At",

            paidAt != null

                ? DateFormat(
                    "dd MMM yyyy, hh:mm a",
                  ).format(
                    paidAt!,
                  )

                : "-",
          ),

          const SizedBox(height: 24),

          //////////////////////////////////////////////////////
          /// ACTIONS

          Row(

            children: [

              //////////////////////////////////////////////////
              /// COLLECT

              if (!fullyPaid &&
                  onCollect != null)

                Expanded(

                  child:
                      ElevatedButton
                          .icon(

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
                        vertical: 14,
                      ),
                    ),

                    onPressed:
                        onCollect,

                    icon:
                        const Icon(
                      Icons.payments,
                    ),

                    label:
                        const Text(
                      "Collect Payment",
                    ),
                  ),
                ),

              if (!fullyPaid &&
                  onCollect != null &&
                  onInvoice != null)

                const SizedBox(
                    width: 14),

              //////////////////////////////////////////////////
              /// INVOICE

              if (onInvoice != null)

                Expanded(

                  child:
                      OutlinedButton
                          .icon(

                    style:
                        OutlinedButton
                            .styleFrom(

                      padding:
                          const EdgeInsets
                              .symmetric(
                        vertical: 14,
                      ),
                    ),

                    onPressed:
                        onInvoice,

                    icon:
                        const Icon(
                      Icons.receipt_long,
                    ),

                    label:
                        const Text(
                      "Invoice",
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// INFO ROW

  Widget _info(
    String label,
    String value,
  ) {

    return Padding(

      padding:
          const EdgeInsets.only(
        bottom: 14,
      ),

      child: Row(

        children: [

          SizedBox(

            width: 140,

            child: Text(

              label,

              style: TextStyle(

                color:
                    Colors.grey.shade600,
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

  ////////////////////////////////////////////////////////////
  /// AMOUNT CARD

  Widget _amountCard({

    required String title,

    required double value,

    required Color color,
  }) {

    return Container(

      padding:
          const EdgeInsets.all(16),

      decoration: BoxDecoration(

        color:
            color.withOpacity(0.08),

        borderRadius:
            BorderRadius.circular(
          16,
        ),
      ),

      child: Column(

        crossAxisAlignment:
            CrossAxisAlignment
                .start,

        children: [

          Text(

            title,

            style: TextStyle(

              color:
                  Colors.grey.shade700,

              fontSize: 13,
            ),
          ),

          const SizedBox(height: 10),

          Text(

            "₹${value.toStringAsFixed(0)}",

            style: TextStyle(

              fontSize: 24,

              fontWeight:
                  FontWeight.bold,

              color: color,
            ),
          ),
        ],
      ),
    );
  }
}