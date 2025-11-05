// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'onboarding_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $onboardingRoute,
  $personalDocumentRoute,
  $personalDocumentValidatingRoute,
  $personalDocumentValidatingErrorRoute,
  $personalDocumentValidatingSuccessRoute,
  $faceRecognitionRoute,
  $faceRecognitionErrorRoute,
  $personalResumeRoute,
  $legalResumeRoute,
  $editEnterpriseAddressRoute,
  $editEnterpriseAddressVerificationRoute,
];

RouteBase get $onboardingRoute => GoRouteData.$route(
  path: '/onboarding',
  factory: $OnboardingRoute._fromState,
);

mixin $OnboardingRoute on GoRouteData {
  static OnboardingRoute _fromState(GoRouterState state) =>
      const OnboardingRoute();

  @override
  String get location => GoRouteData.$location('/onboarding');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $personalDocumentRoute => GoRouteData.$route(
  path: '/onboarding/personal_document',
  factory: $PersonalDocumentRoute._fromState,
);

mixin $PersonalDocumentRoute on GoRouteData {
  static PersonalDocumentRoute _fromState(GoRouterState state) =>
      const PersonalDocumentRoute();

  @override
  String get location => GoRouteData.$location('/onboarding/personal_document');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $personalDocumentValidatingRoute => GoRouteData.$route(
  path: '/onboarding/personal_document/validating',
  factory: $PersonalDocumentValidatingRoute._fromState,
);

mixin $PersonalDocumentValidatingRoute on GoRouteData {
  static PersonalDocumentValidatingRoute _fromState(GoRouterState state) =>
      const PersonalDocumentValidatingRoute();

  @override
  String get location =>
      GoRouteData.$location('/onboarding/personal_document/validating');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $personalDocumentValidatingErrorRoute => GoRouteData.$route(
  path: '/onboarding/personal_document/validating/error',
  factory: $PersonalDocumentValidatingErrorRoute._fromState,
);

mixin $PersonalDocumentValidatingErrorRoute on GoRouteData {
  static PersonalDocumentValidatingErrorRoute _fromState(GoRouterState state) =>
      const PersonalDocumentValidatingErrorRoute();

  @override
  String get location =>
      GoRouteData.$location('/onboarding/personal_document/validating/error');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $personalDocumentValidatingSuccessRoute => GoRouteData.$route(
  path: '/onboarding/personal_document/validating/success',
  factory: $PersonalDocumentValidatingSuccessRoute._fromState,
);

mixin $PersonalDocumentValidatingSuccessRoute on GoRouteData {
  static PersonalDocumentValidatingSuccessRoute _fromState(
    GoRouterState state,
  ) => const PersonalDocumentValidatingSuccessRoute();

  @override
  String get location =>
      GoRouteData.$location('/onboarding/personal_document/validating/success');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $faceRecognitionRoute => GoRouteData.$route(
  path: '/onboarding/personal_document/face_recognition',
  factory: $FaceRecognitionRoute._fromState,
);

mixin $FaceRecognitionRoute on GoRouteData {
  static FaceRecognitionRoute _fromState(GoRouterState state) =>
      const FaceRecognitionRoute();

  @override
  String get location =>
      GoRouteData.$location('/onboarding/personal_document/face_recognition');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $faceRecognitionErrorRoute => GoRouteData.$route(
  path: '/onboarding/personal_document/face_recognition/error',
  factory: $FaceRecognitionErrorRoute._fromState,
);

mixin $FaceRecognitionErrorRoute on GoRouteData {
  static FaceRecognitionErrorRoute _fromState(GoRouterState state) =>
      const FaceRecognitionErrorRoute();

  @override
  String get location => GoRouteData.$location(
    '/onboarding/personal_document/face_recognition/error',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $personalResumeRoute => GoRouteData.$route(
  path: '/onboarding/personal_document/resume',
  factory: $PersonalResumeRoute._fromState,
);

mixin $PersonalResumeRoute on GoRouteData {
  static PersonalResumeRoute _fromState(GoRouterState state) =>
      const PersonalResumeRoute();

  @override
  String get location =>
      GoRouteData.$location('/onboarding/personal_document/resume');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $legalResumeRoute => GoRouteData.$route(
  path: '/onboarding/legal_person/legal_resume',
  factory: $LegalResumeRoute._fromState,
);

mixin $LegalResumeRoute on GoRouteData {
  static LegalResumeRoute _fromState(GoRouterState state) =>
      const LegalResumeRoute();

  @override
  String get location =>
      GoRouteData.$location('/onboarding/legal_person/legal_resume');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $editEnterpriseAddressRoute => GoRouteData.$route(
  path: '/onboarding/legal_person/legal_resume/edit_enterprise_address',
  factory: $EditEnterpriseAddressRoute._fromState,
);

mixin $EditEnterpriseAddressRoute on GoRouteData {
  static EditEnterpriseAddressRoute _fromState(GoRouterState state) =>
      const EditEnterpriseAddressRoute();

  @override
  String get location => GoRouteData.$location(
    '/onboarding/legal_person/legal_resume/edit_enterprise_address',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $editEnterpriseAddressVerificationRoute => GoRouteData.$route(
  path:
      '/onboarding/legal_person/legal_resume/edit_enterprise_address/verification',
  factory: $EditEnterpriseAddressVerificationRoute._fromState,
);

mixin $EditEnterpriseAddressVerificationRoute on GoRouteData {
  static EditEnterpriseAddressVerificationRoute _fromState(
    GoRouterState state,
  ) => const EditEnterpriseAddressVerificationRoute();

  @override
  String get location => GoRouteData.$location(
    '/onboarding/legal_person/legal_resume/edit_enterprise_address/verification',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
