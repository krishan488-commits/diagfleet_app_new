import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../services/booking/booking_service.dart';
import '../../../services/assign/auto_assign_service.dart';

class BookingDashboard extends StatefulWidget {
  const BookingDashboard({super.key});

  @override
  State<BookingDashboard> createState() =>
      _BookingDashboardState();
}

class _BookingDashboardState
    extends State<BookingDashboard> {

  final _formKey = GlobalKey<FormState>();

  final nameCtrl = TextEditingController();
  final mobileCtrl = TextEditingController();
  final addressCtrl = TextEditingController();

  String gender = "Male";
  String serviceType = "Home";

  String? selectedLabId;
  String? selectedLabName;

  List<Map<String, dynamic>> selectedTests = [];

  double totalAmount = 0;

  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  ////////////////////////////////////////////////////////////
  /// SAVE BOOKING
  ////////////////////////////////////////////////////////////

  Future<void> saveBooking() async {

    if (!_formKey.currentState!.validate()) return;

    if (selectedLabId == null) {
      _msg("Select Lab");
      return;
    }

    if (selectedTests.isEmpty) {
      _msg("Select Test");
      return;
    }

    if (selectedDate == null ||
        selectedTime == null) {
      _msg("Select Date & Time");
      return;
    }

    try {

      final tests = selectedTests.map((t) => {

        "testId": t['testId'],
        "testName": t['testName'],
        "price": t['offerPrice'],

      }).toList();

      final bookingId =
          await BookingService().createBooking({

        "patientId":
            "PAT-${DateTime.now().millisecondsSinceEpoch}",

        "firstName": nameCtrl.text,
        "fullName": nameCtrl.text,
        "mobile": mobileCtrl.text,

        "title": gender,

        "lat": 29.662,
        "lng": 77.02,

        "district": "Karnal",

        "labId": selectedLabId,
        "labName": selectedLabName,

        "tests": tests,

        "totalAmount": totalAmount,

        "bookingDate":
            Timestamp.fromDate(selectedDate!),

        "timeSlot":
            selectedTime!.format(context),

        "paymentMode": "Cash",
        "paymentStatus": "Pending",

        "serviceType": serviceType,

        "status": "Booked",

        "createdBy": "ADMIN",
        "createdById": "ADM-001",
      });

      await AutoAssignService()
          .autoAssign(bookingId);

      _msg("Booking Created Successfully ✅");

      clearForm();

    } catch (e) {

      _msg("Error: $e");
    }
  }

  ////////////////////////////////////////////////////////////
  /// CLEAR FORM
  ////////////////////////////////////////////////////////////

  void clearForm() {

    nameCtrl.clear();
    mobileCtrl.clear();
    addressCtrl.clear();

    setState(() {

      selectedLabId = null;
      selectedLabName = null;

      selectedTests.clear();

      totalAmount = 0;

      selectedDate = null;
      selectedTime = null;
    });
  }

  ////////////////////////////////////////////////////////////
  /// MESSAGE
  ////////////////////////////////////////////////////////////

  void _msg(String text) {

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  ////////////////////////////////////////////////////////////
  /// DATE PICKER
  ////////////////////////////////////////////////////////////

  Future pickDate() async {

    final d = await showDatePicker(

      context: context,

      initialDate: DateTime.now(),

      firstDate: DateTime.now(),

      lastDate: DateTime(2100),
    );

    if (d != null) {

      setState(() {
        selectedDate = d;
      });
    }
  }

  ////////////////////////////////////////////////////////////
  /// TIME PICKER
  ////////////////////////////////////////////////////////////

  Future pickTime() async {

    final t = await showTimePicker(

      context: context,

      initialTime: TimeOfDay.now(),
    );

    if (t != null) {

      setState(() {
        selectedTime = t;
      });
    }
  }

  ////////////////////////////////////////////////////////////
  /// UI
  ////////////////////////////////////////////////////////////

  @override
  Widget build(BuildContext context) {

    return SingleChildScrollView(

      padding: const EdgeInsets.all(20),

      child: Form(

        key: _formKey,

        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            ////////////////////////////////////////////////////
            /// HEADER
            ////////////////////////////////////////////////////

            Row(

              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,

              children: [

                const Text(

                  "Booking Dashboard",

                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                ElevatedButton.icon(

                  onPressed: () {},

                  icon: const Icon(Icons.add),

                  label: const Text("New Booking"),
                ),
              ],
            ),

            const SizedBox(height: 30),

            ////////////////////////////////////////////////////
            /// NAME
            ////////////////////////////////////////////////////

            TextFormField(

              controller: nameCtrl,

              decoration: const InputDecoration(

                labelText: "Patient Name",

                border: OutlineInputBorder(),
              ),

              validator: (v) =>
                  v!.isEmpty ? "Required" : null,
            ),

            const SizedBox(height: 20),

            ////////////////////////////////////////////////////
            /// MOBILE
            ////////////////////////////////////////////////////

            TextFormField(

              controller: mobileCtrl,

              keyboardType: TextInputType.phone,

              decoration: const InputDecoration(

                labelText: "Mobile Number",

                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ////////////////////////////////////////////////////
            /// LABS
            ////////////////////////////////////////////////////

            DropdownButtonFormField<String>(

              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),

              value: selectedLabId,

              hint: const Text("Select Lab"),

              items: const [

                DropdownMenuItem(
                  value: "LAB001",
                  child: Text("DiagFleet Lab"),
                ),

                DropdownMenuItem(
                  value: "LAB002",
                  child: Text("SRL Diagnostics"),
                ),
              ],

              onChanged: (v) {

                setState(() {

                  selectedLabId = v;
                });
              },
            ),

            const SizedBox(height: 25),

            ////////////////////////////////////////////////////
            /// TESTS
            ////////////////////////////////////////////////////

            const Text(

              "Select Tests",

              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            ////////////////////////////////////////////////////
            /// CBC
            ////////////////////////////////////////////////////

            Card(

              child: ListTile(

                title: const Text("CBC"),

                subtitle: const Text("₹300"),

                trailing: Checkbox(

                  value: selectedTests.any(
                    (t) => t['testId'] == "CBC",
                  ),

                  onChanged: (v) {

                    setState(() {

                      if (v == true) {

                        selectedTests.add({

                          "testId": "CBC",
                          "testName": "CBC",
                          "offerPrice": 300,
                        });

                        totalAmount += 300;

                      } else {

                        selectedTests.removeWhere(
                          (t) =>
                              t['testId'] == "CBC",
                        );

                        totalAmount -= 300;
                      }
                    });
                  },
                ),
              ),
            ),

            ////////////////////////////////////////////////////
            /// LFT
            ////////////////////////////////////////////////////

            Card(

              child: ListTile(

                title: const Text("LFT"),

                subtitle: const Text("₹500"),

                trailing: Checkbox(

                  value: selectedTests.any(
                    (t) => t['testId'] == "LFT",
                  ),

                  onChanged: (v) {

                    setState(() {

                      if (v == true) {

                        selectedTests.add({

                          "testId": "LFT",
                          "testName": "LFT",
                          "offerPrice": 500,
                        });

                        totalAmount += 500;

                      } else {

                        selectedTests.removeWhere(
                          (t) =>
                              t['testId'] == "LFT",
                        );

                        totalAmount -= 500;
                      }
                    });
                  },
                ),
              ),
            ),

            const SizedBox(height: 25),

            ////////////////////////////////////////////////////
            /// TOTAL
            ////////////////////////////////////////////////////

            Text(

              "Total Amount: ₹$totalAmount",

              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            ////////////////////////////////////////////////////
            /// ADDRESS
            ////////////////////////////////////////////////////

            TextField(

              controller: addressCtrl,

              decoration: const InputDecoration(

                labelText: "Address",

                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            ////////////////////////////////////////////////////
            /// DATE TIME
            ////////////////////////////////////////////////////

            Row(

              children: [

                Expanded(

                  child: ElevatedButton(

                    onPressed: pickDate,

                    child: Text(

                      selectedDate == null

                          ? "Select Date"

                          : selectedDate!
                              .toString()
                              .split(" ")[0],
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(

                  child: ElevatedButton(

                    onPressed: pickTime,

                    child: Text(

                      selectedTime == null

                          ? "Select Time"

                          : selectedTime!
                              .format(context),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 35),

            ////////////////////////////////////////////////////
            /// SAVE BUTTON
            ////////////////////////////////////////////////////

            SizedBox(

              width: double.infinity,
              height: 55,

              child: ElevatedButton(

                onPressed: saveBooking,

                child: const Text(
                  "CREATE BOOKING",
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}