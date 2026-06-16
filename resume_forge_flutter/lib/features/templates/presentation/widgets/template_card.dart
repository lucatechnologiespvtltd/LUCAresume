import 'package:flutter/material.dart';

import '../../domain/entities/resume_template.dart';

class TemplateCard extends StatelessWidget {
  const TemplateCard({super.key, required this.template, required this.onTap});

  final TemplateModel template;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: const Icon(Icons.description_outlined),
        title: Text(template.name),
        subtitle: Text(template.premium ? 'Premium template' : 'Free template'),
        trailing: template.premium ? const Icon(Icons.workspace_premium) : null,
      ),
    );
  }
}
