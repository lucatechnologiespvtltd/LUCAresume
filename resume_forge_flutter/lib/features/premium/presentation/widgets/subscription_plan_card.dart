import 'package:flutter/material.dart';

class SubscriptionPlanCard extends StatelessWidget {
  const SubscriptionPlanCard({
    super.key,
    required this.name,
    required this.price,
    required this.selected,
    required this.onTap,
  });

  final String name;
  final String price;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: RadioListTile<bool>(
        value: true,
        groupValue: selected,
        onChanged: (_) => onTap(),
        title: Text(name),
        secondary: Text(price),
      ),
    );
  }
}
