import 'package:flutter/material.dart';

class BookingExportButton
    extends StatelessWidget {

  final VoidCallback? onExcel;

  final VoidCallback? onPdf;

  final VoidCallback? onPrint;

  const BookingExportButton({

    super.key,

    this.onExcel,

    this.onPdf,

    this.onPrint,
  });

  @override
  Widget build(BuildContext context) {

    return PopupMenuButton<String>(

      tooltip: "Export",

      borderRadius:
          BorderRadius.circular(
        16,
      ),

      onSelected: (value) {

        switch (value) {

          //////////////////////////////////////////////////////
          /// EXCEL

          case "excel":

            if (onExcel != null) {
              onExcel!();
            }

            break;

          //////////////////////////////////////////////////////
          /// PDF

          case "pdf":

            if (onPdf != null) {
              onPdf!();
            }

            break;

          //////////////////////////////////////////////////////
          /// PRINT

          case "print":

            if (onPrint != null) {
              onPrint!();
            }

            break;
        }
      },

      itemBuilder: (_) => [

        ////////////////////////////////////////////////////////
        /// EXCEL

        const PopupMenuItem(

          value: "excel",

          child: Row(

            children: [

              Icon(
                Icons.table_chart,
                color: Colors.green,
              ),

              SizedBox(width: 12),

              Text("Export Excel"),
            ],
          ),
        ),

        ////////////////////////////////////////////////////////
        /// PDF

        const PopupMenuItem(

          value: "pdf",

          child: Row(

            children: [

              Icon(
                Icons.picture_as_pdf,
                color: Colors.red,
              ),

              SizedBox(width: 12),

              Text("Export PDF"),
            ],
          ),
        ),

        ////////////////////////////////////////////////////////
        /// PRINT

        const PopupMenuItem(

          value: "print",

          child: Row(

            children: [

              Icon(
                Icons.print,
                color: Colors.blue,
              ),

              SizedBox(width: 12),

              Text("Print"),
            ],
          ),
        ),
      ],

      //////////////////////////////////////////////////////////
      /// BUTTON UI

      child: Container(

        padding:
            const EdgeInsets.symmetric(

          horizontal: 16,

          vertical: 12,
        ),

        decoration: BoxDecoration(

          color: Colors.white,

          borderRadius:
              BorderRadius.circular(
            14,
          ),

          border: Border.all(
            color:
                Colors.grey.shade300,
          ),

          boxShadow: [

            BoxShadow(

              color: Colors.black
                  .withOpacity(0.03),

              blurRadius: 8,

              offset:
                  const Offset(0, 3),
            ),
          ],
        ),

        child: const Row(

          mainAxisSize:
              MainAxisSize.min,

          children: [

            Icon(
              Icons.download,
              size: 18,
            ),

            SizedBox(width: 10),

            Text(

              "Export",

              style: TextStyle(
                fontWeight:
                    FontWeight.w600,
              ),
            ),

            SizedBox(width: 8),

            Icon(
              Icons.keyboard_arrow_down,
            ),
          ],
        ),
      ),
    );
  }
}