import 'package:flutter/material.dart';
import '../models/resume_model.dart';

class ResumePreview extends StatelessWidget {
  final ResumeModel data;

  const ResumePreview({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // A4 Aspect Ratio: 1 : 1.4142
        final double width = constraints.maxWidth;
        
        return Container(
          width: width,
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                spreadRadius: 2,
              ),
            ],
          ),
          padding: EdgeInsets.all(width * 0.05), // Responsive padding
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                data.fullName.toUpperCase(),
                style: TextStyle(
                  fontSize: width * 0.05,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  letterSpacing: 1.2,
                ),
              ),
              Text(
                data.jobTitle,
                style: TextStyle(
                  fontSize: width * 0.03,
                  color: Colors.blueGrey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  _infoItem(Icons.email, data.email, width),
                  const SizedBox(width: 12),
                  _infoItem(Icons.phone, data.phone, width),
                  const SizedBox(width: 12),
                  _infoItem(Icons.location_on, data.location, width),
                ],
              ),
              const Divider(height: 32, thickness: 1),

              // Summary
              _sectionTitle('SUMMARY', width),
              Text(
                data.summary,
                style: TextStyle(fontSize: width * 0.025, height: 1.5),
              ),
              const SizedBox(height: 24),

              // Experience
              _sectionTitle('EXPERIENCE', width),
              ...data.experience.map((exp) => _experienceItem(exp, width)),
              const SizedBox(height: 16),

              // Education
              _sectionTitle('EDUCATION', width),
              ...data.education.map((edu) => _educationItem(edu, width)),
              const SizedBox(height: 16),

              // Skills
              _sectionTitle('SKILLS', width),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: data.skills
                    .map((skill) => Text(
                          '• $skill',
                          style: TextStyle(fontSize: width * 0.025, fontWeight: FontWeight.w500),
                        ))
                    .toList(),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _infoItem(IconData icon, String text, double width) {
    if (text.isEmpty) return const SizedBox.shrink();
    return Row(
      children: [
        Icon(icon, size: width * 0.025, color: Colors.grey),
        const SizedBox(width: 4),
        Text(text, style: TextStyle(fontSize: width * 0.02, color: Colors.black87)),
      ],
    );
  }

  Widget _sectionTitle(String title, double width) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: width * 0.03,
          fontWeight: FontWeight.bold,
          color: Colors.blueAccent,
          letterSpacing: 1.1,
        ),
      ),
    );
  }

  Widget _experienceItem(ExperienceModel exp, double width) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                exp.position,
                style: TextStyle(fontSize: width * 0.028, fontWeight: FontWeight.bold),
              ),
              Text(
                exp.duration,
                style: TextStyle(fontSize: width * 0.022, color: Colors.grey),
              ),
            ],
          ),
          Text(
            exp.company,
            style: TextStyle(fontSize: width * 0.025, color: Colors.black54, fontStyle: FontStyle.italic),
          ),
          const SizedBox(height: 4),
          Text(
            exp.description,
            style: TextStyle(fontSize: width * 0.023, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _educationItem(EducationModel edu, double width) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                edu.degree,
                style: TextStyle(fontSize: width * 0.028, fontWeight: FontWeight.bold),
              ),
              Text(
                edu.school,
                style: TextStyle(fontSize: width * 0.025, color: Colors.black54),
              ),
            ],
          ),
          Text(
            edu.duration,
            style: TextStyle(fontSize: width * 0.022, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
