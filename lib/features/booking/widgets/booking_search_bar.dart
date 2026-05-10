import 'package:flutter/material.dart';

class BookingSearchBar
    extends StatefulWidget {

  final Function(String value)?
      onChanged;

  final VoidCallback? onFilter;

  final String? hint;

  const BookingSearchBar({

    super.key,

    this.onChanged,

    this.onFilter,

    this.hint,
  });

  @override
  State<BookingSearchBar>
      createState() =>
          _BookingSearchBarState();
}

class _BookingSearchBarState
    extends State<
        BookingSearchBar> {

  final controller =
      TextEditingController();

  bool focused = false;

  @override
  Widget build(BuildContext context) {

    return AnimatedContainer(

      duration:
          const Duration(
        milliseconds: 220,
      ),

      height: 58,

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
            BorderRadius.circular(
          16,
        ),

        border: Border.all(

          color: focused

              ? Colors.blue

              : Colors.grey.shade300,

          width: focused ? 1.4 : 1,
        ),

        boxShadow: [

          BoxShadow(

            color: focused

                ? Colors.blue
                    .withOpacity(
                  0.08,
                )

                : Colors.black
                    .withOpacity(
                  0.03,
                ),

            blurRadius: 12,

            offset:
                const Offset(0, 4),
          ),
        ],
      ),

      child: Row(

        children: [

          //////////////////////////////////////////////////////
          /// SEARCH ICON

          Padding(

            padding:
                const EdgeInsets.only(
              left: 18,
            ),

            child: Icon(

              Icons.search,

              color: focused

                  ? Colors.blue

                  : Colors.grey,
            ),
          ),

          //////////////////////////////////////////////////////
          /// FIELD

          Expanded(

            child: Focus(

              onFocusChange: (v) {

                setState(() {
                  focused = v;
                });
              },

              child: TextField(

                controller:
                    controller,

                onChanged:
                    widget.onChanged,

                decoration:
                    InputDecoration(

                  hintText:

                      widget.hint ??

                      "Search booking, patient, mobile, village...",

                  border:
                      InputBorder.none,

                  contentPadding:
                      const EdgeInsets
                          .symmetric(

                    horizontal: 16,

                    vertical: 16,
                  ),
                ),
              ),
            ),
          ),

          //////////////////////////////////////////////////////
          /// CLEAR

          if (controller
              .text
              .isNotEmpty)

            IconButton(

              tooltip: "Clear",

              onPressed: () {

                controller.clear();

                widget.onChanged
                    ?.call("");
              },

              icon: const Icon(
                Icons.close,
              ),
            ),

          //////////////////////////////////////////////////////
          /// FILTER BUTTON

          if (widget.onFilter !=
              null)

            Container(

              margin:
                  const EdgeInsets.only(
                right: 10,
              ),

              child: InkWell(

                borderRadius:
                    BorderRadius
                        .circular(
                  12,
                ),

                onTap:
                    widget.onFilter,

                child: Container(

                  padding:
                      const EdgeInsets
                          .all(10),

                  decoration:
                      BoxDecoration(

                    color: Colors
                        .blue
                        .shade50,

                    borderRadius:
                        BorderRadius
                            .circular(
                      12,
                    ),
                  ),

                  child: Icon(

                    Icons.tune,

                    color:
                        Colors.blue
                            .shade700,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}