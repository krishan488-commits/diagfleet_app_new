import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
// import '../../../services/user_service.dart'; // old file 
import 'package:diagfleet_app/services/user_service.dart';

class UsersListScreen extends StatefulWidget {
  @override
  State<UsersListScreen> createState() => _UsersListScreenState();
}

class _UsersListScreenState extends State<UsersListScreen> {

  final service = UserService();
  String search = "";
  String roleFilter = "All";

  @override
  Widget build(BuildContext context) {

    return Column(
      children: [

        /// 🔥 KPI
        StreamBuilder<QuerySnapshot>(
          stream: service.streamUsers(),
          builder: (_, snap) {
            if (!snap.hasData) return const SizedBox();

            final docs = snap.data!.docs;
            final total = docs.length;
            final active = docs.where((d) => d["isActive"] == true).length;

            return Row(
              children: [
                _kpi("Total", total),
                _kpi("Active", active),
                _kpi("Inactive", total - active),
              ],
            );
          },
        ),

        const SizedBox(height: 10),

        /// 🔍 SEARCH + FILTER
        Row(
          children: [
            Expanded(
              child: TextField(
                decoration: const InputDecoration(
                  hintText: "Search user...",
                ),
                onChanged: (v) => setState(() => search = v.toLowerCase()),
              ),
            ),
            const SizedBox(width: 10),
            DropdownButton<String>(
              value: roleFilter,
              items: ["All","ADM","BDE","PHL","RUN","SP","HM"]
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (v) => setState(() => roleFilter = v!),
            ),
          ],
        ),

        const SizedBox(height: 10),

        /// 📋 LIST
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: service.streamUsers(),
            builder: (_, snap) {

              if (!snap.hasData) {
                return const Center(child: CircularProgressIndicator());
              }

              final docs = snap.data!.docs.where((d) {
                final data = d.data() as Map<String, dynamic>;

                final name = (data["fullName"] ?? "").toLowerCase();
                final mobile = (data["mobile"] ?? "");

                if (search.isNotEmpty &&
                    !name.contains(search) &&
                    !mobile.contains(search)) return false;

                if (roleFilter != "All" &&
                    data["roleCode"] != roleFilter) return false;

                return true;
              }).toList();

              return ListView.builder(
                itemCount: docs.length,
                itemBuilder: (_, i) {

                  final doc = docs[i];
                  final data = doc.data() as Map<String, dynamic>;
                  final uid = doc.id;

                  return Card(
                    child: ListTile(
                      title: Text(data["fullName"] ?? ""),
                      subtitle: Text("${data["roleCode"]} • ${data["mobile"]}"),

                      leading: CircleAvatar(
                        child: Text(data["fullName"][0]),
                      ),

                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [

                          /// ACTIVE
                          Switch(
                            value: data["isActive"] ?? true,
                            onChanged: (v) {
                              service.toggleActive(uid, v);
                            },
                          ),

                          /// EDIT
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () {
                              Navigator.pushNamed(
                                context,
                                "/edit_user",
                                arguments: {"uid": uid},
                              );
                            },
                          ),

                          /// DELETE
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () async {
                              await service.deleteUser(uid);
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        )
      ],
    );
  }

  Widget _kpi(String title, int value) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              Text(title),
              Text("$value",
                  style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}