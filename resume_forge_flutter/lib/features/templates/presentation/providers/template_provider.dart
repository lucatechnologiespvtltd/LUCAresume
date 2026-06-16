import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../domain/entities/resume_template.dart';
import '../../domain/repositories/template_repository.dart';

class TemplateProvider extends ChangeNotifier {
  TemplateProvider(this._repository);

  final TemplateRepositoryContract _repository;
  StreamSubscription<List<TemplateModel>>? _subscription;

  List<TemplateModel> templates = const [];
  bool isLoading = false;
  String? error;

  void load() {
    isLoading = true;
    notifyListeners();
    _subscription?.cancel();
    _subscription = _repository.watchActiveTemplates().listen(
      (items) {
        templates = items;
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

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
