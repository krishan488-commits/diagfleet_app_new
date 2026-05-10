import 'package:flutter/material.dart';
import 'package:diagfleet_app/features/test_recommendation/screens/test_screen.dart';

class GlobalActionWrapper extends StatelessWidget {
  final Widget child;

  const GlobalActionWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF2563EB),
        child: const Icon(Icons.add),
        onPressed: () => _openActions(context),
      ),
    );
  }

  // 🔥 UPDATED: CENTER POPUP (NOT BOTTOM SHEET)
  void _openActions(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            width: 320,
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text(
                  "Actions",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                // 🔥 MAIN ACTIONS
                _tile(context, "Test Recommendation", Icons.psychology, () {
                  Navigator.pop(context);
                  _openTestScreen(context);
                }),

                _tile(context, "New Booking", Icons.assignment, () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, "/booking");
                }),

                _tile(context, "Patient Registration", Icons.person_add, () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, "/patient");
                }),

                const Divider(),

                // 🔥 EXTRA ACTIONS
                _tile(context, "Add User", Icons.group_add, () {
                  Navigator.pop(context);
                }),

                _tile(context, "Assign Phlebo", Icons.bloodtype, () {
                  Navigator.pop(context);
                }),

                _tile(context, "Assign Runner", Icons.delivery_dining, () {
                  Navigator.pop(context);
                }),

                const Divider(),

                _tile(context, "Reports", Icons.bar_chart, () {
                  Navigator.pop(context);
                }),

                _tile(context, "Labs", Icons.local_hospital, () {
                  Navigator.pop(context);
                }),

                _tile(context, "Payout", Icons.currency_rupee, () {
                  Navigator.pop(context);
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  void _openTestScreen(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const TestScreen(),
    );
  }

  Widget _tile(
      BuildContext context, String title, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFF2563EB)),
            const SizedBox(width: 12),
            Text(title),
          ],
        ),
      ),
    );
  }
}
