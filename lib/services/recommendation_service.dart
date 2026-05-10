class RecommendationResult {
  final List<String> tests;
  final String priority;
  final String note;
  final String package;

  RecommendationResult({
    required this.tests,
    required this.priority,
    required this.note,
    required this.package,
  });
}

class RecommendationService {

  RecommendationResult getResult({
    required List<String> symptoms,
    required List<String> diseases,
    required String severity,
    required String chestPain,
    required String fever3days,
    required String weightLoss,
  }) {

    List<String> tests = [];
    String priority = "Routine";
    String note = "";
    String package = "Basic Health Panel";

    // 🚨 Emergency
    if (chestPain == "Yes" && severity == "Severe") {
      return RecommendationResult(
        tests: ["ECG", "Troponin", "Chest X-Ray"],
        priority: "Urgent",
        note: "⚠️ Possible heart issue. Immediate doctor consult.",
        package: "Cardiac Panel",
      );
    }

    // 🔥 Fever
    if (symptoms.contains("Fever")) {
      tests.addAll(["CBC", "Malaria", "Dengue"]);

      if (fever3days == "Yes") {
        tests.add("Typhoid");
        priority = "Urgent";
      }

      package = "Fever Panel";
      note = "Monitor fever. Hydration advised.";
    }

    // 🧠 Weakness
    if (symptoms.contains("Weakness") || weightLoss == "Yes") {
      tests.addAll(["CBC", "Thyroid", "Vitamin B12"]);
      package = "General Health Panel";
    }

    // 😷 Respiratory
    if (symptoms.contains("Cough") ||
        symptoms.contains("Breathlessness")) {
      tests.addAll(["Chest X-Ray", "CBC"]);
      package = "Respiratory Panel";
    }

    // 🧬 Disease-based
    if (diseases.contains("Diabetes")) {
      tests.addAll(["HbA1c", "Blood Sugar"]);
    }

    if (diseases.contains("BP")) {
      tests.add("Lipid Profile");
    }

    tests = tests.toSet().toList(); // remove duplicates

    return RecommendationResult(
      tests: tests.isEmpty ? ["General Checkup"] : tests,
      priority: priority,
      note: note.isEmpty ? "Routine screening recommended." : note,
      package: package,
    );
  }
}