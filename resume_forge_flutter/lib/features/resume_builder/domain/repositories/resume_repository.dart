import '../entities/resume.dart';

abstract interface class ResumeRepositoryContract {
  Stream<List<ResumeModel>> watchResumes();
  Future<ResumeModel> save(ResumeModel resume);
  Future<void> delete(String resumeId);
}
