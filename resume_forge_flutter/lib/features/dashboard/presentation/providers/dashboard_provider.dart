import 'package:flutter/foundation.dart';

class DashboardProvider extends ChangeNotifier {
  int resumeCount = 0;
  bool isPremium = false;

  void update({required int resumes, required bool premium}) {
    if (resumeCount == resumes && isPremium == premium) return;
    resumeCount = resumes;
    isPremium = premium;
    notifyListeners();
  }
}
