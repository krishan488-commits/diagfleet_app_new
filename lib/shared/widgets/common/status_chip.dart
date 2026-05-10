import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class StatusChip extends StatelessWidget {
  final String status;

  const StatusChip({super.key, required this.status});

  Color getColor() {
    switch (status) {
      case "Lead":
        return AppColors.grey;
      case "Confirmed":
        return AppColors.primary;
      case "Collected":
        return AppColors.warning;
      case "Completed":
        return AppColors.success;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: getColor().withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(status, style: TextStyle(color: getColor())),
    );
  }
}
