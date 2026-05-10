import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// 🔥 WALLET SERVICE IMPORT
import '../service/wallet_service.dart';

class PenaltyListScreen extends StatelessWidget {
  const PenaltyListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Penalties")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('penalties')
            .orderBy('createdAt', descending: true)
            .snapshots(),
        builder: (context, snap) {

          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snap.data!.docs;

          if (docs.isEmpty) {
            return const Center(child: Text("No penalties"));
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, i) {
              final doc = docs[i];
              final p = doc.data() as Map<String, dynamic>;

              final amount = (p['amount'] ?? 0).toDouble();
              final status = p['status'] ?? "pending";
              final userId = p['userId'] ?? "";

              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  title: Text("₹$amount - ${p['userType'] ?? ''}"),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Reason: ${p['reason'] ?? ''}"),
                      Text("Status: $status"),
                    ],
                  ),

                  /// 🔥 ACTION BUTTON
                  trailing: status == "pending"
                      ? IconButton(
                          icon: const Icon(Icons.money_off,
                              color: Colors.red),

                          onPressed: () async {
                            try {

                              /// 🔥 1) WALLET AUTO DEBIT
                              await WalletService().debit(
                                userId: userId,
                                amount: amount,
                                refId: doc.id,
                              );

                              /// 🔥 2) UPDATE PENALTY STATUS
                              await doc.reference.update({
                                "status": "deducted",
                                "deductedAt":
                                    FieldValue.serverTimestamp(),
                              });

                              /// 🔥 SUCCESS MESSAGE
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Penalty deducted successfully"),
                                ),
                              );

                            } catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Error: $e"),
                                ),
                              );
                            }
                          },
                        )
                      : const Icon(Icons.check_circle,
                          color: Colors.green),
                ),
              );
            },
          );
        },
      ),
    );
  }
}