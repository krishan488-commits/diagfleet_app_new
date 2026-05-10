import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BookingNotesPanel
    extends StatefulWidget {

  final List<BookingNote> notes;

  final Function(String text)?
      onAdd;

  const BookingNotesPanel({

    super.key,

    required this.notes,

    this.onAdd,
  });

  @override
  State<BookingNotesPanel>
      createState() =>
          _BookingNotesPanelState();
}

class _BookingNotesPanelState
    extends State<
        BookingNotesPanel> {

  final controller =
      TextEditingController();

  ////////////////////////////////////////////////////////////
  /// ADD NOTE

  void add() {

    final text =
        controller.text.trim();

    if (text.isEmpty) return;

    widget.onAdd?.call(text);

    controller.clear();
  }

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

                  "Booking Notes",

                  style: TextStyle(

                    fontSize: 18,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),

              Container(

                padding:
                    const EdgeInsets
                        .symmetric(

                  horizontal: 12,

                  vertical: 6,
                ),

                decoration:
                    BoxDecoration(

                  color:
                      Colors.blue
                          .shade50,

                  borderRadius:
                      BorderRadius
                          .circular(
                    30,
                  ),
                ),

                child: Text(

                  "${widget.notes.length} Notes",

                  style: TextStyle(

                    color:
                        Colors.blue
                            .shade700,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          //////////////////////////////////////////////////////
          /// ADD BOX

          if (widget.onAdd != null)

            Row(

              children: [

                Expanded(

                  child: TextField(

                    controller:
                        controller,

                    minLines: 1,

                    maxLines: 4,

                    decoration:
                        InputDecoration(

                      hintText:
                          "Write note...",

                      filled: true,

                      fillColor:
                          Colors
                              .grey
                              .shade50,

                      border:
                          OutlineInputBorder(

                        borderRadius:
                            BorderRadius
                                .circular(
                          14,
                        ),

                        borderSide:
                            BorderSide.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 14),

                ElevatedButton(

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

                      horizontal: 20,

                      vertical: 18,
                    ),
                  ),

                  onPressed: add,

                  child: const Text(
                    "Add",
                  ),
                ),
              ],
            ),

          if (widget.onAdd != null)

            const SizedBox(height: 24),

          //////////////////////////////////////////////////////
          /// EMPTY

          if (widget.notes.isEmpty)

            Container(

              width: double.infinity,

              padding:
                  const EdgeInsets.all(
                30,
              ),

              alignment:
                  Alignment.center,

              child: Column(

                children: [

                  Icon(

                    Icons.note_alt_outlined,

                    size: 54,

                    color:
                        Colors.grey
                            .shade400,
                  ),

                  const SizedBox(
                      height: 14),

                  Text(

                    "No notes available",

                    style: TextStyle(

                      color: Colors
                          .grey
                          .shade600,
                    ),
                  ),
                ],
              ),
            ),

          //////////////////////////////////////////////////////
          /// NOTES

          ...widget.notes.map(

            (note) {

              return Container(

                margin:
                    const EdgeInsets.only(
                  bottom: 14,
                ),

                padding:
                    const EdgeInsets
                        .all(16),

                decoration:
                    BoxDecoration(

                  color:
                      Colors.grey
                          .shade50,

                  borderRadius:
                      BorderRadius
                          .circular(
                    14,
                  ),
                ),

                child: Column(

                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    //////////////////////////////////////////////////
                    /// HEADER

                    Row(

                      children: [

                        CircleAvatar(

                          radius: 18,

                          backgroundColor:
                              Colors.blue,

                          child: Text(

                            note.createdBy
                                .substring(
                              0,
                              1,
                            )
                                .toUpperCase(),

                            style:
                                const TextStyle(
                              color:
                                  Colors
                                      .white,
                            ),
                          ),
                        ),

                        const SizedBox(
                            width: 12),

                        Expanded(

                          child: Column(

                            crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,

                            children: [

                              Text(

                                note.createdBy,

                                style:
                                    const TextStyle(
                                  fontWeight:
                                      FontWeight
                                          .bold,
                                ),
                              ),

                              const SizedBox(
                                  height:
                                      2),

                              Text(

                                DateFormat(

                                  "dd MMM yyyy, hh:mm a",
                                ).format(
                                  note.createdAt,
                                ),

                                style:
                                    TextStyle(
                                  fontSize:
                                      12,

                                  color: Colors
                                      .grey
                                      .shade600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    //////////////////////////////////////////////////
                    /// TEXT

                    Text(

                      note.text,

                      style: const TextStyle(
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// MODEL

class BookingNote {

  final String text;

  final String createdBy;

  final DateTime createdAt;

  BookingNote({

    required this.text,

    required this.createdBy,

    required this.createdAt,
  });
}