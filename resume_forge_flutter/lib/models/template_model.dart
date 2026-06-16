class TemplateModel {
  final String id;
  final String name;
  final bool premium;
  final String thumbnail;
  final bool active;

  const TemplateModel({
    required this.id,
    required this.name,
    required this.premium,
    required this.thumbnail,
    required this.active,
  });

  factory TemplateModel.fromMap(String id, Map<String, dynamic> map) {
    return TemplateModel(
      id: id,
      name: map['name'] as String? ?? '',
      premium: map['premium'] as bool? ?? false,
      thumbnail: map['thumbnail'] as String? ?? '',
      active: map['active'] as bool? ?? false,
    );
  }
}
