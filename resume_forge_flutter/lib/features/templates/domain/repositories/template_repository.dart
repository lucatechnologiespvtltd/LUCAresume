import '../entities/resume_template.dart';

abstract interface class TemplateRepositoryContract {
  Stream<List<TemplateModel>> watchActiveTemplates();
}
