import 'package:flutter/material.dart';
import 'package:diagfleet_app/services/recommendation_service.dart';
import 'result_screen.dart';

class TestScreen extends StatefulWidget {
  const TestScreen({super.key});

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {

  final nameCtrl = TextEditingController();
  final ageCtrl = TextEditingController();
  final villageCtrl = TextEditingController();
  final medicineCtrl = TextEditingController();

  String gender = "Male";

  List<String> symptoms = [];
  List<String> diseases = [];

  String severity = "Mild";

  String takingMedicine = "No";
  String fever3days = "No";
  String weightLoss = "No";
  String chestPain = "No";

  bool isDataLoaded = false;

  final List<String> symptomList = [
    "Fever","Cough","Weakness","Chest Pain",
    "Headache","Vomiting","Breathlessness"
  ];

  final List<String> diseaseList = [
    "Diabetes","BP","Thyroid","Heart","Asthma","None"
  ];

  @override
  Widget build(BuildContext context) {

    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    if (!isDataLoaded && args != null) {
      nameCtrl.text = args["name"] ?? "";
      ageCtrl.text = args["age"] ?? "";
      villageCtrl.text = args["village"] ?? "";
      isDataLoaded = true;
    }

    /// 🔥 FIX: MATERIAL WRAPPER (MAIN CHANGE)
    return Material(
      color: Colors.transparent,
      child: Container(
        height: MediaQuery.of(context).size.height * 0.95,
        decoration: const BoxDecoration(
          color: Color(0xFFF9FAFB),
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [

            /// HANDLE
            Container(
              margin: const EdgeInsets.all(8),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[400],
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            /// HEADER
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Text(
                    "Test Recommendation",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  )
                ],
              ),
            ),

            if (args != null)
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text("Existing patient loaded"),
              ),

            /// FORM
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [

                    _card("👤 Patient Information", Column(
                      children: [
                        _input(nameCtrl, "Full Name"),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(child: _input(ageCtrl, "Age")),
                            const SizedBox(width: 10),
                            Expanded(child: _dropdown()),
                          ],
                        ),
                        const SizedBox(height: 10),
                        _input(villageCtrl, "Village"),
                      ],
                    )),

                    _card("⚠️ Symptoms", Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: symptomList.map((e) => _chip(e, symptoms)).toList(),
                    )),

                    _card("🧬 Medical History", Wrap(
                      spacing: 8,
                      children: diseaseList.map((e) => _chip(e, diseases)).toList(),
                    )),

                    _card("📋 Health Questions", Column(
                      children: [
                        _radio("Taking regular medicine?", takingMedicine, (v)=>setState(()=>takingMedicine=v)),
                        _radio("Fever more than 3 days?", fever3days, (v)=>setState(()=>fever3days=v)),
                        _radio("Recent weight loss?", weightLoss, (v)=>setState(()=>weightLoss=v)),
                        _radio("Chest pain or discomfort?", chestPain, (v)=>setState(()=>chestPain=v)),
                      ],
                    )),

                    _card("💊 Current Medicines",
                      _input(medicineCtrl, "Enter medicines")
                    ),

                    _card("🚨 Severity", Row(
                      children: [
                        _severityBtn("Mild", Colors.green),
                        _severityBtn("Moderate", Colors.orange),
                        _severityBtn("Severe", Colors.red),
                      ],
                    )),

                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),

            /// BUTTON
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [

                  const Text(
                    "This is a screening support tool, not a diagnosis",
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),

                  const SizedBox(height: 10),

                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2563EB),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () {

                        if(nameCtrl.text.isEmpty){
                          _error("Enter patient name");
                          return;
                        }

                        final service = RecommendationService();

                        final result = service.getResult(
                          symptoms: symptoms,
                          diseases: diseases,
                          severity: severity,
                          chestPain: chestPain,
                          fever3days: fever3days,
                          weightLoss: weightLoss,
                        );

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ResultScreen(
                              result: result,
                              patient: {
                                "name": nameCtrl.text,
                                "age": ageCtrl.text,
                                "village": villageCtrl.text,
                              },
                            ),
                          ),
                        );
                      },
                      child: const Text("Get Smart Recommendation"),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  // ---------------- UI ----------------

  Widget _card(String title, Widget child){
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          child
        ],
      ),
    );
  }

  Widget _input(TextEditingController c, String hint){
    return TextField(
      controller: c,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: const Color(0xFFF3F4F6),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _dropdown(){
    return DropdownButtonFormField(
      value: gender,
      items: ["Male","Female","Other"]
          .map((e)=>DropdownMenuItem(value: e, child: Text(e)))
          .toList(),
      onChanged: (v)=>setState(()=>gender=v.toString()),
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFFF3F4F6),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _chip(String text, List list){
    final selected = list.contains(text);

    return GestureDetector(
      onTap: (){
        setState(() {
          selected ? list.remove(text) : list.add(text);
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF2563EB) : Colors.grey[200],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(text,
          style: TextStyle(color: selected ? Colors.white : Colors.black),
        ),
      ),
    );
  }

  Widget _radio(String title, String value, Function(String) onChanged){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title),
        Row(
          children: [
            Radio(value: "Yes", groupValue: value,
                onChanged: (v)=>onChanged(v.toString())),
            const Text("Yes"),
            Radio(value: "No", groupValue: value,
                onChanged: (v)=>onChanged(v.toString())),
            const Text("No"),
          ],
        ),
      ],
    );
  }

  Widget _severityBtn(String text, Color color){
    final selected = severity == text;

    return Expanded(
      child: GestureDetector(
        onTap: ()=>setState(()=>severity=text),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? color : Colors.grey[200],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            text,
            style: TextStyle(
              color: selected ? Colors.white : Colors.black,
            ),
          ),
        ),
      ),
    );
  }

  void _error(String msg){
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg))
    );
  }
}