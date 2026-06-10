import 'package:flutter/material.dart';

class ResumeBuilderScreen extends StatefulWidget {
  const ResumeBuilderScreen({super.key});

  @override
  State<ResumeBuilderScreen> createState() => _ResumeBuilderScreenState();
}

class _ResumeBuilderScreenState extends State<ResumeBuilderScreen> {
  int _currentStep = 0;
  final int _totalSteps = 7;

  final List<String> _stepTitles = [
    'Personal Info',
    'Work Experience',
    'Education',
    'Skills',
    'Projects',
    'Certifications',
    'Preview'
  ];

  void _nextStep() {
    if (_currentStep < _totalSteps - 1) {
      setState(() => _currentStep++);
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Resume'),
        actions: [
          TextButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Draft saved successfully!')),
              );
            },
            icon: const Icon(Icons.save_outlined),
            label: const Text('Save Draft'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          // Progress Indicator
          _buildProgressBar(),
          
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: _buildStepContent(),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildProgressBar() {
    return Column(
      children: [
        LinearProgressIndicator(
          value: (_currentStep + 1) / _totalSteps,
          backgroundColor: Theme.of(context).colorScheme.surfaceVariant,
          minHeight: 6,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Step ${_currentStep + 1} of $_totalSteps',
                style: Theme.of(context).textTheme.labelMedium,
              ),
              Text(
                _stepTitles[_currentStep],
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0: return _buildPersonalInfoForm();
      case 1: return _buildWorkExperienceForm();
      case 2: return _buildEducationForm();
      case 3: return _buildSkillsForm();
      case 4: return _buildProjectsForm();
      case 5: return _buildCertificationsForm();
      case 6: return _buildPreview();
      default: return const SizedBox.shrink();
    }
  }

  Widget _buildPersonalInfoForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Personal Details', 'Enter your basic contact information.'),
        const SizedBox(height: 24),
        _buildTextField('Full Name', Icons.person_outline),
        const SizedBox(height: 16),
        _buildTextField('Professional Title', Icons.work_outline, hint: 'e.g. Senior Software Engineer'),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildTextField('Email', Icons.email_outlined)),
            const SizedBox(width: 16),
            Expanded(child: _buildTextField('Phone', Icons.phone_outlined)),
          ],
        ),
        const SizedBox(height: 16),
        _buildTextField('Location', Icons.location_on_outlined, hint: 'City, Country'),
        const SizedBox(height: 16),
        _buildTextField('Summary', null, maxLines: 4, hint: 'Briefly describe your career goals and achievements...'),
      ],
    );
  }

  Widget _buildWorkExperienceForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Work Experience', 'List your professional background.'),
        const SizedBox(height: 16),
        _buildEntryCard('Software Engineer', 'Google', '2021 - Present'),
        _buildEntryCard('Junior Developer', 'Startup Inc', '2019 - 2021'),
        const SizedBox(height: 16),
        _buildAddButton('Add Experience'),
      ],
    );
  }

  Widget _buildEducationForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Education', 'Your academic qualifications.'),
        const SizedBox(height: 16),
        _buildEntryCard('M.S. Computer Science', 'Stanford University', '2017 - 2019'),
        const SizedBox(height: 16),
        _buildAddButton('Add Education'),
      ],
    );
  }

  Widget _buildSkillsForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Skills', 'Showcase your technical and soft skills.'),
        const SizedBox(height: 24),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            Chip(label: const Text('Flutter'), onDeleted: () {}),
            Chip(label: const Text('Dart'), onDeleted: () {}),
            Chip(label: const Text('Firebase'), onDeleted: () {}),
            Chip(label: const Text('UI Design'), onDeleted: () {}),
            ActionChip(
              avatar: const Icon(Icons.add, size: 16),
              label: const Text('Add Skill'),
              onPressed: () {},
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProjectsForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Projects', 'Highlight your best work.'),
        const SizedBox(height: 16),
        _buildEntryCard('ResumeForge App', 'Full-stack Flutter project', '2023'),
        const SizedBox(height: 16),
        _buildAddButton('Add Project'),
      ],
    );
  }

  Widget _buildCertificationsForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Certifications', 'Licenses and certifications.'),
        const SizedBox(height: 16),
        _buildEntryCard('Google Cloud Professional', 'Google', '2022'),
        const SizedBox(height: 16),
        _buildAddButton('Add Certification'),
      ],
    );
  }

  Widget _buildPreview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Final Preview', 'Review your resume before exporting.'),
        const SizedBox(height: 24),
        Container(
          width: double.infinity,
          height: 400,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: const Center(child: Text('Interactive PDF Preview Map')),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }

  Widget _buildTextField(String label, IconData? icon, {int maxLines = 1, String? hint}) {
    return TextField(
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: icon != null ? Icon(icon) : null,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Theme.of(context).colorScheme.surface,
      ),
    );
  }

  Widget _buildEntryCard(String title, String subtitle, String date) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('$subtitle • $date'),
        trailing: IconButton(icon: const Icon(Icons.edit_outlined), onPressed: () {}),
      ),
    );
  }

  Widget _buildAddButton(String label) {
    return OutlinedButton.icon(
      onPressed: () {},
      icon: const Icon(Icons.add),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5)),
        ],
      ),
      child: Row(
        children: [
          if (_currentStep > 0)
            Expanded(
              child: OutlinedButton(
                onPressed: _previousStep,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Previous'),
              ),
            ),
          if (_currentStep > 0) const SizedBox(width: 16),
          Expanded(
            child: FilledButton(
              onPressed: _nextStep,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(_currentStep == _totalSteps - 1 ? 'Finish & Download' : 'Next Step'),
            ),
          ),
        ],
      ),
    );
  }
}
