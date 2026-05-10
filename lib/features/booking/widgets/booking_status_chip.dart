import 'package:flutter/material.dart';

class BookingStatusChip
    extends StatelessWidget {

  final String status;

  const BookingStatusChip({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {

    final config =
        _getStatusConfig(status);

    return Container(

      padding:
          const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),

      decoration: BoxDecoration(

        color: config.color
            .withOpacity(0.12),

        borderRadius:
            BorderRadius.circular(30),

        border: Border.all(
          color: config.color
              .withOpacity(0.25),
        ),
      ),

      child: Row(

        mainAxisSize:
            MainAxisSize.min,

        children: [

          //////////////////////////////////////////////////////
          /// DOT

          Container(

            width: 8,
            height: 8,

            decoration: BoxDecoration(
              color: config.color,
              shape: BoxShape.circle,
            ),
          ),

          const SizedBox(width: 8),

          //////////////////////////////////////////////////////
          /// TEXT

          Flexible(

            child: Text(

              config.label,

              overflow:
                  TextOverflow.ellipsis,

              style: TextStyle(

                color: config.color,

                fontSize: 12,

                fontWeight:
                    FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// STATUS CONFIG

  _StatusConfig _getStatusConfig(
    String value,
  ) {

    switch (
        value.toLowerCase()) {

      ////////////////////////////////////////////////////////
      /// PENDING

      case "pending":

        return _StatusConfig(

          label: "Pending",

          color: Colors.orange,
        );

      ////////////////////////////////////////////////////////
      /// CONFIRMED

      case "confirmed":

        return _StatusConfig(

          label: "Confirmed",

          color: Colors.blue,
        );

      ////////////////////////////////////////////////////////
      /// PHLEBO ASSIGNED

      case "phleboassigned":

        return _StatusConfig(

          label:
              "Phlebo Assigned",

          color: Colors.deepPurple,
        );

      ////////////////////////////////////////////////////////
      /// SAMPLE COLLECTED

      case "samplecollected":

        return _StatusConfig(

          label:
              "Sample Collected",

          color: Colors.indigo,
        );

      ////////////////////////////////////////////////////////
      /// IN TRANSIT

      case "intransit":

        return _StatusConfig(

          label: "In Transit",

          color: Colors.teal,
        );

      ////////////////////////////////////////////////////////
      /// LAB RECEIVED

      case "labreceived":

        return _StatusConfig(

          label:
              "Lab Received",

          color: Colors.cyan,
        );

      ////////////////////////////////////////////////////////
      /// PROCESSING

      case "processing":

        return _StatusConfig(

          label: "Processing",

          color: Colors.amber,
        );

      ////////////////////////////////////////////////////////
      /// COMPLETED

      case "completed":

        return _StatusConfig(

          label: "Completed",

          color: Colors.green,
        );

      ////////////////////////////////////////////////////////
      /// CANCELLED

      case "cancelled":

        return _StatusConfig(

          label: "Cancelled",

          color: Colors.red,
        );

      ////////////////////////////////////////////////////////
      /// FAILED

      case "failed":

        return _StatusConfig(

          label: "Failed",

          color: Colors.redAccent,
        );

      ////////////////////////////////////////////////////////
      /// DEFAULT

      default:

        return _StatusConfig(

          label: value,

          color: Colors.grey,
        );
    }
  }
}

////////////////////////////////////////////////////////////
/// MODEL

class _StatusConfig {

  final String label;

  final Color color;

  _StatusConfig({

    required this.label,

    required this.color,
  });
}