import 'package:flutter/material.dart';

class PremiumFeatureItem extends StatelessWidget {
  final String title;
  final bool isLocked;

  const PremiumFeatureItem({
    super.key,
    required this.title,
    this.isLocked = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(
            isLocked ? Icons.lock_outline : Icons.check_circle,
            color: isLocked ? Colors.grey : Colors.green,
            size: 20,
          ),
          const SizedBox(width: 12),
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              color: isLocked ? Colors.grey.shade600 : Colors.black87,
              decoration: isLocked ? TextDecoration.none : null,
            ),
          ),
        ],
      ),
    );
  }
}
