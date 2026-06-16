import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../domain/entities/resume.dart';
import '../../domain/repositories/resume_repository.dart';

class ResumeProvider extends ChangeNotifier {
  ResumeProvider(this._repository);

  final ResumeRepositoryContract _repository;
  StreamSubscription<List<ResumeModel>>? _subscription;

  List<ResumeModel> resumes = const [];
  bool isLoading = false;
  String? error;

  void watchResumes() {
    isLoading = true;
    notifyListeners();
    _subscription?.cancel();
    _subscription = _repository.watchResumes().listen(
      (items) {
        resumes = items;
        isLoading = false;
        error = null;
        notifyListeners();
      },
      onError: (Object value) {
        error = value.toString();
        isLoading = false;
        notifyListeners();
      },
    );
  }

  Future<ResumeModel?> save(ResumeModel resume) async {
    try {
      return await _repository.save(resume);
    } catch (value) {
      error = value.toString();
      notifyListeners();
      return null;
    }
  }

  Future<void> delete(String resumeId) => _repository.delete(resumeId);

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
