import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class WalletScreen extends StatelessWidget {
  final String userId;

  const WalletScreen({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Wallet")),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('wallets')
            .doc(userId)
            .snapshots(),
        builder: (context, snap) {

          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snap.data!.data() as Map<String, dynamic>? ?? {};

          return Column(
            children: [

              ListTile(
                title: const Text("Balance"),
                trailing: Text("₹${data['balance'] ?? 0}"),
              ),

              ListTile(
                title: const Text("Total Earnings"),
                trailing: Text("₹${data['totalEarnings'] ?? 0}"),
              ),

              ListTile(
                title: const Text("Total Penalty"),
                trailing: Text("₹${data['totalPenalty'] ?? 0}"),
              ),
            ],
          );
        },
      ),
    );
  }
}