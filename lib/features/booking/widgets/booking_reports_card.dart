import 'package:flutter/material.dart';

class BookingReportsCard
    extends StatelessWidget {

  final bool reportUploaded;

  final String? reportUrl;

  final String? reportStatus;

  final DateTime? uploadedAt;

  final VoidCallback? onUpload;

  final VoidCallback? onView;

  final VoidCallback? onDownload;

  const BookingReportsCard({

    super.key,

    required this.reportUploaded,

    this.reportUrl,

    this.reportStatus,

    this.uploadedAt,

    this.onUpload,

    this.onView,

    this.onDownload,
  });

  @override
  Widget build(BuildContext context) {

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

                  "Reports",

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

                  color: reportUploaded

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

                  reportUploaded

                      ? "Uploaded"

                      : "Pending",

                  style: TextStyle(

                    color: reportUploaded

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
          /// EMPTY

          if (!reportUploaded)

            Container(

              width: double.infinity,

              padding:
                  const EdgeInsets.all(
                30,
              ),

              decoration: BoxDecoration(

                color:
                    Colors.orange
                        .shade50,

                borderRadius:
                    BorderRadius
                        .circular(
                  16,
                ),
              ),

              child: Column(

                children: [

                  Icon(

                    Icons
                        .description_outlined,

                    size: 64,

                    color:
                        Colors.orange,
                  ),

                  const SizedBox(
                      height: 16),

                  const Text(

                    "Report Not Uploaded",

                    style: TextStyle(

                      fontSize: 18,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                      height: 10),

                  Text(

                    "Upload pathology reports to complete booking workflow.",

                    textAlign:
                        TextAlign.center,

                    style: TextStyle(

                      color: Colors
                          .grey
                          .shade700,

                      height: 1.5,
                    ),
                  ),

                  const SizedBox(
                      height: 24),

                  //////////////////////////////////////////////////
                  /// UPLOAD

                  if (onUpload != null)

                    ElevatedButton.icon(

                      style:
                          ElevatedButton
                              .styleFrom(

                        backgroundColor:
                            Colors.orange,

                        foregroundColor:
                            Colors.white,

                        padding:
                            const EdgeInsets
                                .symmetric(

                          horizontal: 22,

                          vertical: 16,
                        ),

                        shape:
                            RoundedRectangleBorder(

                          borderRadius:
                              BorderRadius
                                  .circular(
                            14,
                          ),
                        ),
                      ),

                      onPressed:
                          onUpload,

                      icon: const Icon(
                        Icons.upload,
                      ),

                      label: const Text(
                        "Upload Report",
                      ),
                    ),
                ],
              ),
            ),

          //////////////////////////////////////////////////////
          /// REPORT EXISTS

          if (reportUploaded)

            Container(

              width: double.infinity,

              padding:
                  const EdgeInsets.all(
                20,
              ),

              decoration: BoxDecoration(

                color:
                    Colors.green
                        .shade50,

                borderRadius:
                    BorderRadius
                        .circular(
                  16,
                ),
              ),

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                children: [

                  //////////////////////////////////////////////////
                  /// ICON + TITLE

                  Row(

                    children: [

                      Container(

                        width: 56,
                        height: 56,

                        decoration:
                            const BoxDecoration(

                          color:
                              Colors.green,

                          shape:
                              BoxShape.circle,
                        ),

                        child: const Icon(

                          Icons.picture_as_pdf,

                          color:
                              Colors.white,

                          size: 28,
                        ),
                      ),

                      const SizedBox(
                          width: 16),

                      Expanded(

                        child: Column(

                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                          children: [

                            const Text(

                              "Lab Report Ready",

                              style: TextStyle(

                                fontSize:
                                    18,

                                fontWeight:
                                    FontWeight
                                        .bold,
                              ),
                            ),

                            const SizedBox(
                                height:
                                    6),

                            Text(

                              reportStatus ??
                                  "Completed",

                              style: TextStyle(

                                color: Colors
                                    .grey
                                    .shade700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(
                      height: 24),

                  //////////////////////////////////////////////////
                  /// ACTIONS

                  Row(

                    children: [

                      //////////////////////////////////////////////////
                      /// VIEW

                      if (onView != null)

                        Expanded(

                          child:
                              ElevatedButton
                                  .icon(

                            style:
                                ElevatedButton
                                    .styleFrom(

                              backgroundColor:
                                  Colors.blue,

                              foregroundColor:
                                  Colors.white,

                              padding:
                                  const EdgeInsets
                                      .symmetric(
                                vertical:
                                    14,
                              ),
                            ),

                            onPressed:
                                onView,

                            icon:
                                const Icon(
                              Icons
                                  .visibility,
                            ),

                            label:
                                const Text(
                              "View",
                            ),
                          ),
                        ),

                      if (onView != null &&
                          onDownload !=
                              null)

                        const SizedBox(
                            width: 14),

                      //////////////////////////////////////////////////
                      /// DOWNLOAD

                      if (onDownload !=
                          null)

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
                                vertical:
                                    14,
                              ),
                            ),

                            onPressed:
                                onDownload,

                            icon:
                                const Icon(
                              Icons
                                  .download,
                            ),

                            label:
                                const Text(
                              "Download",
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}