import 'package:flutter/material.dart';

class KpiCard extends StatelessWidget {
  final String title;
  final String value;
  final String? growth;
  final IconData? icon;
  final Color? color;
  final VoidCallback? onTap;

  const KpiCard({
    super.key,
    required this.title,
    required this.value,
    this.growth,
    this.icon,
    this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    final isNegative = (growth ?? "").contains("-");

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,

      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 4),
            )
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// 🔥 HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),

                if (icon != null)
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: (color ?? Colors.blue).withOpacity(0.1),
                    child: Icon(
                      icon,
                      size: 16,
                      color: color ?? Colors.blue,
                    ),
                  ),
              ],
            ),

            const SizedBox(height: 12),

            /// 🔥 VALUE
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            /// 🔥 GROWTH (optional)
            if (growth != null)
              Row(
                children: [
                  Icon(
                    isNegative
                        ? Icons.arrow_downward
                        : Icons.arrow_upward,
                    size: 14,
                    color: isNegative ? Colors.red : Colors.green,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    growth!,
                    style: TextStyle(
                      color: isNegative ? Colors.red : Colors.green,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}