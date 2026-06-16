import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/template_provider.dart';
import '../widgets/template_card.dart';

class TemplateStoreScreen extends StatefulWidget {
  const TemplateStoreScreen({super.key});

  @override
  State<TemplateStoreScreen> createState() => _TemplateStoreScreenState();
}

class _TemplateStoreScreenState extends State<TemplateStoreScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TemplateProvider>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TemplateProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Resume Templates')),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: provider.templates.length,
              itemBuilder: (context, index) => TemplateCard(
                template: provider.templates[index],
                onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Template selected.')),
                ),
              ),
            ),
    );
  }
}
