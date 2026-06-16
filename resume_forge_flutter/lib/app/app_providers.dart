import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../features/auth_provider.dart';
import '../features/dashboard/presentation/providers/dashboard_provider.dart';
import '../features/premium/data/repositories/firestore_subscription_repository.dart';
import '../features/premium/presentation/providers/subscription_provider.dart';
import '../features/resume_builder/data/repositories/firestore_resume_repository.dart';
import '../features/resume_builder/presentation/providers/resume_provider.dart';
import '../features/templates/data/repositories/firestore_template_repository.dart';
import '../features/templates/presentation/providers/template_provider.dart';
import '../features/user_profile/presentation/providers/profile_provider.dart';
import '../features/user_profile/data/repositories/firestore_profile_repository.dart';
import '../repositories/resume_repository.dart';
import '../repositories/subscription_repository.dart';
import '../repositories/template_repository.dart';

List<SingleChildWidget> buildAppProviders() => [
      ChangeNotifierProvider(create: (_) => AuthProvider()),
      ChangeNotifierProvider(create: (_) => DashboardProvider()),
      ChangeNotifierProvider(
        create: (_) => ResumeProvider(
          FirestoreResumeRepository(ResumeRepository()),
        ),
      ),
      ChangeNotifierProvider(
        create: (_) => TemplateProvider(
          FirestoreTemplateRepository(TemplateRepository()),
        ),
      ),
      ChangeNotifierProvider(
        create: (_) => SubscriptionProvider(
          FirestoreSubscriptionRepository(SubscriptionRepository()),
        ),
      ),
      ChangeNotifierProvider(
        create: (_) => ProfileProvider(FirestoreProfileRepository()),
      ),
    ];
