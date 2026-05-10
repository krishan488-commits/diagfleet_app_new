import 'package:flutter/material.dart';

class BookingInfoCard
    extends StatelessWidget {

  final String title;

  final List<BookingInfoItem>
      items;

  final Widget? trailing;

  const BookingInfoCard({

    super.key,

    required this.title,

    required this.items,

    this.trailing,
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

              Expanded(

                child: Text(

                  title,

                  style: const TextStyle(

                    fontSize: 18,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),

              if (trailing != null)
                trailing!,
            ],
          ),

          const SizedBox(height: 20),

          //////////////////////////////////////////////////////
          /// ITEMS

          ...items.map(

            (e) => _item(e),
          ),
        ],
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// ITEM

  Widget _item(
    BookingInfoItem item,
  ) {

    return Padding(

      padding:
          const EdgeInsets.only(
        bottom: 16,
      ),

      child: Row(

        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          //////////////////////////////////////////////////////
          /// ICON

          Container(

            width: 40,
            height: 40,

            decoration: BoxDecoration(

              color:
                  item.color
                      .withOpacity(0.1),

              borderRadius:
                  BorderRadius.circular(
                12,
              ),
            ),

            child: Icon(

              item.icon,

              size: 20,

              color: item.color,
            ),
          ),

          const SizedBox(width: 14),

          //////////////////////////////////////////////////////
          /// CONTENT

          Expanded(

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

              children: [

                //////////////////////////////////////////////////
                /// LABEL

                Text(

                  item.label,

                  style: TextStyle(

                    fontSize: 13,

                    color: Colors
                        .grey.shade600,
                  ),
                ),

                const SizedBox(height: 4),

                //////////////////////////////////////////////////
                /// VALUE

                Text(

                  item.value,

                  style: const TextStyle(

                    fontSize: 15,

                    fontWeight:
                        FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// MODEL

class BookingInfoItem {

  final String label;

  final String value;

  final IconData icon;

  final Color color;

  BookingInfoItem({

    required this.label,

    required this.value,

    required this.icon,

    required this.color,
  });
}