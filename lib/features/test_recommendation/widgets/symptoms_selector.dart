import 'package:flutter/material.dart';

class SymptomsSelector extends StatefulWidget {
  final Function(List<String>) onChanged;
  const SymptomsSelector({super.key, required this.onChanged});

  @override
  State<SymptomsSelector> createState() => _SymptomsSelectorState();
}

class _SymptomsSelectorState extends State<SymptomsSelector> {
  final List<String> symptoms = [
    "Fever", "Cough", "Weakness", "Chest Pain"
  ];
  List<String> selected = [];

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          spacing: 8,
          runSpacing: 8,
          children: symptoms.map((s) {
            final isSelected = selected.contains(s);
            return GestureDetector(
              onTap: () {
                setState(() {
                  isSelected ? selected.remove(s) : selected.add(s);
                });
                widget.onChanged(selected);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF2563EB) : Colors.grey[200],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  s,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}