import 'package:flutter/material.dart';

class SeveritySelector extends StatefulWidget {
  final Function(String) onChanged;
  const SeveritySelector({super.key, required this.onChanged});

  @override
  State<SeveritySelector> createState() => _SeveritySelectorState();
}

class _SeveritySelectorState extends State<SeveritySelector> {
  String selected = "Mild";

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: ["Mild", "Moderate", "Severe"].map((e) {
            final isSelected = selected == e;
            return Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() => selected = e);
                  widget.onChanged(e);
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.blue : Colors.grey[200],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    e,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                    ),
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