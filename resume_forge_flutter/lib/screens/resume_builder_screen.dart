import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/resume_model.dart';
import '../repositories/resume_repository.dart';
import '../widgets/resume_preview.dart';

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

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _jobTitleController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _summaryController = TextEditingController();

  final List<String> _skills = ['Flutter', 'Dart', 'Firebase'];
  bool _isSaving = false;
  String _resumeId = '';

  @override
  void initState() {
    super.initState();
    _loadDraft();
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _jobTitleController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _locationController.dispose();
    _summaryController.dispose();
    super.dispose();
  }

  Future<void> _loadDraft() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _fullNameController.text = prefs.getString('resume_fullName') ?? '';
      _jobTitleController.text = prefs.getString('resume_jobTitle') ?? '';
      _emailController.text = prefs.getString('resume_email') ?? '';
      _phoneController.text = prefs.getString('resume_phone') ?? '';
      _locationController.text = prefs.getString('resume_location') ?? '';
      _summaryController.text = prefs.getString('resume_summary') ?? '';
      _skills
        ..clear()
        ..addAll(prefs.getStringList('resume_skills') ?? const []);
    });
  }

  Future<void> _saveDraft() async {
    setState(() => _isSaving = true);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('resume_fullName', _fullNameController.text);
    await prefs.setString('resume_jobTitle', _jobTitleController.text);
    await prefs.setString('resume_email', _emailController.text);
    await prefs.setString('resume_phone', _phoneController.text);
    await prefs.setString('resume_location', _locationController.text);
    await prefs.setString('resume_summary', _summaryController.text);
    await prefs.setStringList('resume_skills', _skills);
    if (mounted) {
      setState(() => _isSaving = false);
    }
  }

  Future<void> _saveToCloud() async {
    await _saveDraft();
    try {
      final saved = await ResumeRepository().save(
        _buildResumeModel().copyWith(id: _resumeId),
      );
      _resumeId = saved.id;
      if (mounted) _showMessage(context, 'Resume saved securely.');
    } catch (error) {
      if (mounted) {
        _showMessage(context, 'Local draft saved. Cloud save failed: $error');
      }
    }
  }

  void _nextStep() {
    if (_currentStep == 0 && !_formKey.currentState!.validate()) {
      return;
    }

    if (_currentStep < _totalSteps - 1) {
      setState(() => _currentStep++);
      _saveDraft();
    } else {
      _saveToCloud();
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    }
  }

  ResumeModel _buildResumeModel() {
    return ResumeModel(
      id: 'draft',
      fullName: _fullNameController.text.isEmpty
          ? 'Your Name'
          : _fullNameController.text,
      jobTitle: _jobTitleController.text.isEmpty
          ? 'Professional Title'
          : _jobTitleController.text,
      email: _emailController.text.isEmpty
          ? 'example@email.com'
          : _emailController.text,
      phone: _phoneController.text.isEmpty
          ? '+1 234 567 890'
          : _phoneController.text,
      location: _locationController.text.isEmpty
          ? 'City, Country'
          : _locationController.text,
      summary: _summaryController.text.isEmpty
          ? 'Add a brief career summary here to help hiring managers understand your strengths.'
          : _summaryController.text,
      experience: [
        ExperienceModel(
          company: 'Example Co.',
          position: 'Software Engineer',
          duration: '2021 - Present',
          description: 'Built mobile and web applications with Flutter.',
        ),
      ],
      education: [
        EducationModel(
          school: 'Sample University',
          degree: 'B.Sc. Computer Science',
          duration: '2017 - 2021',
        ),
      ],
      skills: _skills,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Resume'),
        actions: [
          TextButton.icon(
            onPressed: _isSaving ? null : _saveToCloud,
            icon: const Icon(Icons.save_outlined),
            label: Text(_isSaving ? 'Saving...' : 'Save Draft'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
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
          backgroundColor:
              Theme.of(context).colorScheme.surfaceContainerHighest,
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
      case 0:
        return _buildPersonalInfoForm();
      case 1:
        return _buildWorkExperienceForm();
      case 2:
        return _buildEducationForm();
      case 3:
        return _buildSkillsForm();
      case 4:
        return _buildProjectsForm();
      case 5:
        return _buildCertificationsForm();
      case 6:
        return _buildPreview();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildPersonalInfoForm() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(
              'Personal Details', 'Enter your basic contact information.'),
          const SizedBox(height: 24),
          _buildTextField(
            label: 'Full Name',
            icon: Icons.person_outline,
            controller: _fullNameController,
            validator: (value) => (value == null || value.trim().isEmpty)
                ? 'Please enter your full name'
                : null,
          ),
          const SizedBox(height: 16),
          _buildTextField(
            label: 'Professional Title',
            icon: Icons.work_outline,
            controller: _jobTitleController,
            hint: 'e.g. Senior Software Engineer',
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  label: 'Email',
                  icon: Icons.email_outlined,
                  controller: _emailController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your email';
                    }
                    if (!value.contains('@')) {
                      return 'Enter a valid email';
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  label: 'Phone',
                  icon: Icons.phone_outlined,
                  controller: _phoneController,
                  validator: (value) => (value == null || value.trim().isEmpty)
                      ? 'Phone is required'
                      : null,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildTextField(
            label: 'Location',
            icon: Icons.location_on_outlined,
            controller: _locationController,
            hint: 'City, Country',
          ),
          const SizedBox(height: 16),
          _buildTextField(
            label: 'Summary',
            icon: null,
            controller: _summaryController,
            maxLines: 4,
            hint: 'Briefly describe your career goals and achievements...',
          ),
        ],
      ),
    );
  }

  Widget _buildWorkExperienceForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(
            'Work Experience', 'List your professional background.'),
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
        _buildEntryCard(
            'M.S. Computer Science', 'Stanford University', '2017 - 2019'),
        const SizedBox(height: 16),
        _buildAddButton('Add Education'),
      ],
    );
  }

  Widget _buildSkillsForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(
            'Skills', 'Showcase your technical and soft skills.'),
        const SizedBox(height: 24),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ..._skills.map((skill) =>
                Chip(label: Text(skill), onDeleted: () => _removeSkill(skill))),
            ActionChip(
              avatar: const Icon(Icons.add, size: 16),
              label: const Text('Add Skill'),
              onPressed: () => _showMessage(
                  context, 'Use the save button to preserve skills.'),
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
        _buildEntryCard(
            'ResumeForge App', 'Full-stack Flutter project', '2023'),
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
        _buildSectionHeader(
            'Final Preview', 'Review your resume before exporting.'),
        const SizedBox(height: 24),
        ResumePreview(data: _buildResumeModel()),
      ],
    );
  }

  Widget _buildSectionHeader(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context)
              .textTheme
              .headlineSmall
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }

  Widget _buildTextField(
      {required String label,
      IconData? icon,
      required TextEditingController controller,
      int maxLines = 1,
      String? hint,
      String? Function(String?)? validator}) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      validator: validator,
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
        trailing: IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () =>
                _showMessage(context, 'Edit resume entries later.')),
      ),
    );
  }

  Widget _buildAddButton(String label) {
    return OutlinedButton.icon(
      onPressed: () =>
          _showMessage(context, '$label feature will be available soon.'),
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
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, -5)),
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
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Previous'),
              ),
            ),
          if (_currentStep > 0) const SizedBox(width: 12),
          Expanded(
            child: FilledButton(
              onPressed: _nextStep,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(_currentStep == _totalSteps - 1 ? 'Finish' : 'Next'),
            ),
          ),
        ],
      ),
    );
  }

  void _removeSkill(String skill) {
    setState(() => _skills.remove(skill));
    _saveDraft();
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}
