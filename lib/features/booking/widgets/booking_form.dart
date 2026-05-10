import 'package:flutter/material.dart';

import '../models/booking_model.dart';

class BookingForm
    extends StatefulWidget {

  final BookingModel? booking;

  final Function(
    Map<String, dynamic> data,
  ) onSubmit;

  final bool loading;

  const BookingForm({

    super.key,

    this.booking,

    required this.onSubmit,

    this.loading = false,
  });

  @override
  State<BookingForm>
      createState() =>
          _BookingFormState();
}

class _BookingFormState
    extends State<BookingForm> {

  ////////////////////////////////////////////////////////////
  /// FORM

  final _formKey =
      GlobalKey<FormState>();

  ////////////////////////////////////////////////////////////
  /// CONTROLLERS

  late TextEditingController
      patientController;

  late TextEditingController
      mobileController;

  late TextEditingController
      ageController;

  late TextEditingController
      addressController;

  late TextEditingController
      villageController;

  late TextEditingController
      districtController;

  late TextEditingController
      stateController;

  late TextEditingController
      pincodeController;

  late TextEditingController
      amountController;

  late TextEditingController
      notesController;

  ////////////////////////////////////////////////////////////
  /// DATA

  String gender = "Male";

  bool urgent = false;

  bool homeCollection = true;

  final List<String> tests = [];

  final List<String>
      availableTests = [

    "CBC",

    "LFT",

    "KFT",

    "Lipid Profile",

    "HbA1c",

    "Vitamin D",

    "Thyroid Profile",

    "Urine Routine",
  ];

  @override
  void initState() {

    super.initState();

    final b = widget.booking;

    patientController =
        TextEditingController(
      text: b?.patientName ?? '',
    );

    mobileController =
        TextEditingController(
      text: b?.mobile ?? '',
    );

    ageController =
        TextEditingController(
      text:
          b?.age.toString() ?? '',
    );

    addressController =
        TextEditingController(
      text: b?.address ?? '',
    );

    villageController =
        TextEditingController(
      text: b?.village ?? '',
    );

    districtController =
        TextEditingController(
      text: b?.district ?? '',
    );

    stateController =
        TextEditingController(
      text: b?.state ?? '',
    );

    pincodeController =
        TextEditingController(
      text: b?.pincode ?? '',
    );

    amountController =
        TextEditingController(
      text:
          b?.amount.toString() ??
              '',
    );

    notesController =
        TextEditingController(
      text: b?.notes ?? '',
    );

    gender = b?.gender ?? "Male";

    urgent = b?.isUrgent ?? false;

    homeCollection =
        b?.isHomeCollection ??
            true;

    tests.addAll(b?.tests ?? []);
  }

  ////////////////////////////////////////////////////////////
  /// SUBMIT

  void submit() {

    if (!_formKey.currentState!
        .validate()) {

      return;
    }

    widget.onSubmit({

      "patientName":
          patientController.text
              .trim(),

      "mobile":
          mobileController.text
              .trim(),

      "gender": gender,

      "age": int.tryParse(
            ageController.text,
          ) ??
          0,

      "address":
          addressController.text
              .trim(),

      "village":
          villageController.text
              .trim(),

      "district":
          districtController.text
              .trim(),

      "state":
          stateController.text
              .trim(),

      "pincode":
          pincodeController.text
              .trim(),

      "amount":
          double.tryParse(
                amountController
                    .text,
              ) ??
              0,

      "notes":
          notesController.text
              .trim(),

      "tests": tests,

      "isUrgent": urgent,

      "isHomeCollection":
          homeCollection,
    });
  }

  @override
  Widget build(BuildContext context) {

    return Form(

      key: _formKey,

      child: Column(

        crossAxisAlignment:
            CrossAxisAlignment
                .start,

        children: [

          //////////////////////////////////////////////////////
          /// PATIENT INFO

          _section(
            "Patient Information",
          ),

          Row(

            children: [

              Expanded(
                child: _field(

                  controller:
                      patientController,

                  label:
                      "Patient Name",

                  validator: (v) {

                    if (v == null ||
                        v.isEmpty) {

                      return "Required";
                    }

                    return null;
                  },
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: _field(

                  controller:
                      mobileController,

                  label: "Mobile",

                  keyboard:
                      TextInputType.phone,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Row(

            children: [

              Expanded(
                child: _dropdown(),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: _field(

                  controller:
                      ageController,

                  label: "Age",

                  keyboard:
                      TextInputType.number,
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          //////////////////////////////////////////////////////
          /// ADDRESS

          _section("Address"),

          _field(

            controller:
                addressController,

            label: "Address",

            maxLines: 2,
          ),

          const SizedBox(height: 16),

          Row(

            children: [

              Expanded(
                child: _field(

                  controller:
                      villageController,

                  label:
                      "Village",
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: _field(

                  controller:
                      districtController,

                  label:
                      "District",
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Row(

            children: [

              Expanded(
                child: _field(

                  controller:
                      stateController,

                  label: "State",
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: _field(

                  controller:
                      pincodeController,

                  label:
                      "Pincode",

                  keyboard:
                      TextInputType.number,
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          //////////////////////////////////////////////////////
          /// TESTS

          _section("Tests"),

          Wrap(

            spacing: 10,

            runSpacing: 10,

            children:
                availableTests.map(

              (test) {

                final selected =
                    tests.contains(
                  test,
                );

                return FilterChip(

                  label: Text(test),

                  selected:
                      selected,

                  onSelected: (v) {

                    setState(() {

                      if (v) {

                        tests.add(test);

                      } else {

                        tests.remove(
                          test,
                        );
                      }
                    });
                  },
                );
              },
            ).toList(),
          ),

          const SizedBox(height: 24),

          //////////////////////////////////////////////////////
          /// PAYMENT

          _section("Payment"),

          _field(

            controller:
                amountController,

            label: "Amount",

            keyboard:
                TextInputType.number,
          ),

          const SizedBox(height: 24),

          //////////////////////////////////////////////////////
          /// OPTIONS

          _section("Options"),

          SwitchListTile(

            contentPadding:
                EdgeInsets.zero,

            value: urgent,

            title: const Text(
              "Urgent Booking",
            ),

            onChanged: (v) {

              setState(() {
                urgent = v;
              });
            },
          ),

          SwitchListTile(

            contentPadding:
                EdgeInsets.zero,

            value: homeCollection,

            title: const Text(
              "Home Collection",
            ),

            onChanged: (v) {

              setState(() {
                homeCollection =
                    v;
              });
            },
          ),

          const SizedBox(height: 24),

          //////////////////////////////////////////////////////
          /// NOTES

          _section("Notes"),

          _field(

            controller:
                notesController,

            label: "Notes",

            maxLines: 4,
          ),

          const SizedBox(height: 30),

          //////////////////////////////////////////////////////
          /// BUTTON

          SizedBox(

            width: double.infinity,

            height: 54,

            child:
                ElevatedButton.icon(

              style:
                  ElevatedButton
                      .styleFrom(

                backgroundColor:
                    Colors.blue,

                foregroundColor:
                    Colors.white,

                shape:
                    RoundedRectangleBorder(

                  borderRadius:
                      BorderRadius
                          .circular(
                    14,
                  ),
                ),
              ),

              onPressed:
                  widget.loading
                      ? null
                      : submit,

              icon: widget.loading

                  ? const SizedBox(

                      width: 18,
                      height: 18,

                      child:
                          CircularProgressIndicator(
                        color:
                            Colors.white,
                        strokeWidth:
                            2,
                      ),
                    )

                  : const Icon(
                      Icons.save,
                    ),

              label: Text(

                widget.booking ==
                        null

                    ? "Create Booking"

                    : "Update Booking",
              ),
            ),
          ),
        ],
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// SECTION

  Widget _section(
    String title,
  ) {

    return Padding(

      padding:
          const EdgeInsets.only(
        bottom: 14,
      ),

      child: Text(

        title,

        style: const TextStyle(

          fontSize: 18,

          fontWeight:
              FontWeight.bold,
        ),
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// FIELD

  Widget _field({

    required TextEditingController
        controller,

    required String label,

    TextInputType? keyboard,

    int maxLines = 1,

    String? Function(String?)?
        validator,
  }) {

    return TextFormField(

      controller: controller,

      keyboardType: keyboard,

      maxLines: maxLines,

      validator: validator,

      decoration: InputDecoration(

        labelText: label,

        filled: true,

        fillColor:
            Colors.grey.shade50,

        border:
            OutlineInputBorder(

          borderRadius:
              BorderRadius.circular(
            14,
          ),

          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  ////////////////////////////////////////////////////////////
  /// DROPDOWN

  Widget _dropdown() {

    return DropdownButtonFormField<
        String>(

      value: gender,

      decoration: InputDecoration(

        labelText: "Gender",

        filled: true,

        fillColor:
            Colors.grey.shade50,

        border:
            OutlineInputBorder(

          borderRadius:
              BorderRadius.circular(
            14,
          ),

          borderSide: BorderSide.none,
        ),
      ),

      items: const [

        DropdownMenuItem(
          value: "Male",
          child: Text("Male"),
        ),

        DropdownMenuItem(
          value: "Female",
          child: Text("Female"),
        ),

        DropdownMenuItem(
          value: "Other",
          child: Text("Other"),
        ),
      ],

      onChanged: (v) {

        if (v != null) {

          setState(() {
            gender = v;
          });
        }
      },
    );
  }
}