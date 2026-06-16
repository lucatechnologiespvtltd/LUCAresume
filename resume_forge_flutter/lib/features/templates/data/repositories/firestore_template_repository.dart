import '../../../../repositories/template_repository.dart';
import '../../domain/entities/resume_template.dart';
import '../../domain/repositories/template_repository.dart';

class FirestoreTemplateRepository implements TemplateRepositoryContract {
  FirestoreTemplateRepository(this._repository);

  final TemplateRepository _repository;

  @override
  Stream<List<TemplateModel>> watchActiveTemplates() =>
      _repository.watchActiveTemplates();
}
