class ResumeModel {
  final String id;
  final String fullName;
  final String jobTitle;
  final String email;
  final String phone;
  final String location;
  final String summary;
  final List<ExperienceModel> experience;
  final List<EducationModel> education;
  final List<String> skills;

  ResumeModel({
    required this.id,
    required this.fullName,
    required this.jobTitle,
    required this.email,
    required this.phone,
    required this.location,
    required this.summary,
    required this.experience,
    required this.education,
    required this.skills,
  });

  factory ResumeModel.empty() => ResumeModel(
        id: '',
        fullName: '',
        jobTitle: '',
        email: '',
        phone: '',
        location: '',
        summary: '',
        experience: [],
        education: [],
        skills: [],
      );
}

class ExperienceModel {
  final String company;
  final String position;
  final String duration;
  final String description;

  ExperienceModel({
    required this.company,
    required this.position,
    required this.duration,
    required this.description,
  });
}

class EducationModel {
  final String school;
  final String degree;
  final String duration;

  EducationModel({
    required this.school,
    required this.degree,
    required this.duration,
  });
}
