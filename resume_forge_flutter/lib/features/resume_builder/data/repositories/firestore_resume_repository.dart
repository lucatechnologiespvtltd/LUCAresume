import '../../../../repositories/resume_repository.dart';
import '../../domain/entities/resume.dart';
import '../../domain/repositories/resume_repository.dart';

class FirestoreResumeRepository implements ResumeRepositoryContract {
  FirestoreResumeRepository(this._repository);

  final ResumeRepository _repository;

  @override
  Future<void> delete(String resumeId) => _repository.delete(resumeId);

  @override
  Future<ResumeModel> save(ResumeModel resume) => _repository.save(resume);

  @override
  Stream<List<ResumeModel>> watchResumes() => _repository.watchResumes();
}
