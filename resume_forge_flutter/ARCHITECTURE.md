# ResumeLuca Architecture

ResumeLuca uses feature-first Clean Architecture with Provider for presentation
state.

```text
lib/
|-- app/
|   |-- app.dart
|   `-- app_providers.dart
|-- core/
|   |-- constants/
|   |-- errors/
|   |-- theme/
|   `-- utils/
|-- features/
|   |-- authentication/
|   |   |-- data/repositories/
|   |   |-- domain/repositories/
|   |   `-- presentation/{providers,screens}/
|   |-- dashboard/presentation/screens/
|   |-- resume_builder/
|   |   |-- data/repositories/
|   |   |-- domain/{entities,repositories}/
|   |   `-- presentation/{providers,screens,widgets}/
|   |-- templates/
|   |   |-- data/repositories/
|   |   |-- domain/{entities,repositories}/
|   |   `-- presentation/{providers,screens,widgets}/
|   |-- premium/
|   |   |-- data/{repositories,services}/
|   |   |-- domain/{entities,repositories}/
|   |   `-- presentation/{providers,screens}/
|   `-- user_profile/presentation/{providers,screens}/
|-- shared/widgets/
`-- main.dart
```

## Layer Rules

- Presentation depends on domain contracts, never directly on Firebase.
- Data implements domain repository contracts.
- Providers own UI state, subscriptions, loading states, and errors.
- Firebase documents containing user data live below `users/{uid}`.
- Razorpay creates checkout UI only. A trusted backend must create orders,
  verify signatures, and grant subscriptions.

The original flat folders remain temporarily as compatibility implementations.
New work should be added inside the corresponding feature module. Existing
screens can be moved incrementally without changing app behavior.
