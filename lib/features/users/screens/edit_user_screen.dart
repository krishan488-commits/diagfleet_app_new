import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class EditUserScreen extends StatefulWidget {
  final String userId;

  const EditUserScreen({super.key, required this.userId});

  @override
  State<EditUserScreen> createState() => _EditUserScreenState();
}

class _EditUserScreenState extends State<EditUserScreen> {

  Map<String, dynamic>? data;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    final doc = await FirebaseFirestore.instance
        .collection("users")
        .doc(widget.userId)
        .get();

    setState(() {
      data = doc.data();
    });
  }

  @override
  Widget build(BuildContext context) {

    if (data == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      children: [

        Text("Edit User: ${data!["fullName"]}"),

        SwitchListTile(
          title: const Text("Active"),
          value: data!["isActive"] ?? true,
          onChanged: (val) async {
            await FirebaseFirestore.instance
                .collection("users")
                .doc(widget.userId)
                .update({"isActive": val});
            load();
          },
        ),
      ],
    );
  }
}