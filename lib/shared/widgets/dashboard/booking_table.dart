import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../services/assign/auto_assign_service.dart';

class BookingTable extends StatelessWidget {
  final List<QueryDocumentSnapshot> bookings;

  const BookingTable({super.key, required this.bookings});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columnSpacing: 20,
        columns: const [
          DataColumn(label: Text("ID")),
          DataColumn(label: Text("Patient")),
          DataColumn(label: Text("Mobile")),
          DataColumn(label: Text("Test")),
          DataColumn(label: Text("Status")),
          DataColumn(label: Text("Actions")),
        ],
        rows: bookings.map((doc) {
          final b = doc.data() as Map<String, dynamic>;

          return DataRow(cells: [
            DataCell(Text(doc.id)),
            DataCell(Text(b['fullName'] ?? '-')),
            DataCell(Text(b['mobile'] ?? '-')),
            DataCell(Text(
              (b['tests'] != null && b['tests'].isNotEmpty)
                  ? b['tests'][0]['testName']
                  : '-',
            )),
            DataCell(_statusChip(b['status'] ?? '')),

            /// 🔥 ACTIONS (UPDATED)
            DataCell(Row(
              children: [
                /// 👁 VIEW
                IconButton(
                  icon: const Icon(Icons.remove_red_eye),
                  tooltip: "View",
                  onPressed: () => _showDetails(context, b),
                ),

                /// ⚡ AUTO ASSIGN (NEW)
                IconButton(
                  icon: const Icon(Icons.auto_fix_high, color: Colors.blue),
                  tooltip: "Auto Assign",
                  onPressed: () async {
                    await AutoAssignService()
                        .autoAssignBooking(doc.id);

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Auto Assigned")),
                    );
                  },
                ),

                /// 🔄 COMPLETE
                IconButton(
                  icon: const Icon(Icons.check_circle, color: Colors.green),
                  tooltip: "Mark Completed",
                  onPressed: () =>
                      _updateStatus(doc.id, "Completed"),
                ),

                /// ❌ DELETE
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  tooltip: "Delete",
                  onPressed: () => _delete(context, doc.id),
                ),
              ],
            )),
          ]);
        }).toList(),
      ),
    );
  }

  /// 🔥 STATUS CHIP
  Widget _statusChip(String status) {
    Color color;

    switch (status) {
      case "Booked":
        color = Colors.orange;
        break;
      case "Assigned":
        color = Colors.purple;
        break;
      case "In Transit":
        color = Colors.blue;
        break;
      case "Completed":
        color = Colors.green;
        break;
      default:
        color = Colors.grey;
    }

    return Chip(
      label: Text(status),
      backgroundColor: color.withOpacity(0.15),
      labelStyle: TextStyle(color: color, fontWeight: FontWeight.bold),
    );
  }

  /// 👁 VIEW DETAILS
  void _showDetails(BuildContext context, Map data) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(data['fullName'] ?? ''),
        content: Text(
          "Mobile: ${data['mobile']}\n"
          "Status: ${data['status']}\n"
          "Amount: ₹${data['totalAmount'] ?? 0}",
        ),
      ),
    );
  }

  /// 🔄 UPDATE STATUS
  Future<void> _updateStatus(String bookingId, String status) async {
    await FirebaseFirestore.instance
        .collection('bookings')
        .doc(bookingId)
        .update({"status": status});
  }

  /// ❌ DELETE WITH CONFIRMATION
  void _delete(BuildContext context, String bookingId) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Booking"),
        content: const Text("Are you sure?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              await FirebaseFirestore.instance
                  .collection('bookings')
                  .doc(bookingId)
                  .delete();

              Navigator.pop(context);
            },
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}