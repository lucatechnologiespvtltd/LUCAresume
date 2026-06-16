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

  ResumeModel copyWith({
    String? id,
    String? fullName,
    String? jobTitle,
    String? email,
    String? phone,
    String? location,
    String? summary,
    List<ExperienceModel>? experience,
    List<EducationModel>? education,
    List<String>? skills,
  }) {
    return ResumeModel(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      jobTitle: jobTitle ?? this.jobTitle,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      location: location ?? this.location,
      summary: summary ?? this.summary,
      experience: experience ?? this.experience,
      education: education ?? this.education,
      skills: skills ?? this.skills,
    );
  }

  factory ResumeModel.fromMap(String id, Map<String, dynamic> map) {
    return ResumeModel(
      id: id,
      fullName: map['fullName'] as String? ?? '',
      jobTitle: map['jobTitle'] as String? ?? '',
      email: map['email'] as String? ?? '',
      phone: map['phone'] as String? ?? '',
      location: map['location'] as String? ?? '',
      summary: map['summary'] as String? ?? '',
      experience: (map['experience'] as List<dynamic>? ?? [])
          .map((item) => ExperienceModel.fromMap(item as Map<String, dynamic>))
          .toList(),
      education: (map['education'] as List<dynamic>? ?? [])
          .map((item) => EducationModel.fromMap(item as Map<String, dynamic>))
          .toList(),
      skills: List<String>.from(map['skills'] as List<dynamic>? ?? []),
    );
  }

  Map<String, dynamic> toMap() => {
        'fullName': fullName,
        'jobTitle': jobTitle,
        'email': email,
        'phone': phone,
        'location': location,
        'summary': summary,
        'experience': experience.map((item) => item.toMap()).toList(),
        'education': education.map((item) => item.toMap()).toList(),
        'skills': skills,
      };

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

  factory ExperienceModel.fromMap(Map<String, dynamic> map) => ExperienceModel(
        company: map['company'] as String? ?? '',
        position: map['position'] as String? ?? '',
        duration: map['duration'] as String? ?? '',
        description: map['description'] as String? ?? '',
      );

  Map<String, dynamic> toMap() => {
        'company': company,
        'position': position,
        'duration': duration,
        'description': description,
      };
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

  factory EducationModel.fromMap(Map<String, dynamic> map) => EducationModel(
        school: map['school'] as String? ?? '',
        degree: map['degree'] as String? ?? '',
        duration: map['duration'] as String? ?? '',
      );

  Map<String, dynamic> toMap() => {
        'school': school,
        'degree': degree,
        'duration': duration,
      };
}
