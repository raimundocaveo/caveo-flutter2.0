import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../features/v2/onboarding/legal_person/legal_resume/ui/address/select_opening_city/select_address_screen.dart';
import '../../../features/v2/onboarding/legal_person/legal_resume/ui/address/select_physical_address_verification_screen.dart';
import '../../../features/v2/onboarding/legal_person/legal_resume/ui/legal_resume_screen.dart';
import '../../../features/v2/onboarding/natural_person/face_recognition/face_recognition_screen.dart';
import '../../../features/v2/onboarding/natural_person/face_recognition/face_recognition_validation_error.dart';
import '../../../features/v2/onboarding/natural_person/personal_identification/ui/document_validated_error_screen.dart';
import '../../../features/v2/onboarding/natural_person/personal_identification/ui/document_validated_success_screen.dart';
import '../../../features/v2/onboarding/natural_person/personal_identification/ui/personal_document_validating_screen.dart';
import '../../../features/v2/onboarding/natural_person/personal_identification/ui/personal_identification_screen.dart';
import '../../../features/v2/onboarding/natural_person/personal_resume/ui/personal_resume_screen.dart';
import '../../../features/v2/onboarding/ui/onboarding_screen.dart';

part 'onboarding_routes.g.dart';

/// Rotas de onboarding (v2)
/// Features de cadastro de pessoa física e jurídica
class OnboardingRoutes {
  static const onboarding = '/onboarding';
  static const personalDocument = '/onboarding/personal_document';
  static const personalDocumentValidating = '/onboarding/personal_document/validating';
  static const personalDocumentValidatingError = '/onboarding/personal_document/validating/error';
  static const personalDocumentValidatingSuccess = '/onboarding/personal_document/validating/success';
  static const faceRecognition = '/onboarding/personal_document/face_recognition';
  static const faceRecognitionError = '/onboarding/personal_document/face_recognition/error';
  static const personalResume = '/onboarding/personal_document/resume';
  static const legalResume = '/onboarding/legal_person/legal_resume';
  static const editEnterpriseAddress = '/onboarding/legal_person/legal_resume/edit_enterprise_address';
  static const editEnterpriseAddressVerification = '/onboarding/legal_person/legal_resume/edit_enterprise_address/verification';

  static final routes = [
    ...$appRoutes,
  ];
}

/// Onboarding route - Tela inicial de onboarding
@TypedGoRoute<OnboardingRoute>(path: '/onboarding')
@immutable
class OnboardingRoute extends GoRouteData with $OnboardingRoute {
  const OnboardingRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const OnboardingScreen();
  }
}

/// Personal Document route - Identificação pessoal
@TypedGoRoute<PersonalDocumentRoute>(path: '/onboarding/personal_document')
@immutable
class PersonalDocumentRoute extends GoRouteData with $PersonalDocumentRoute {
  const PersonalDocumentRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const PersonalIdentificationScreen();
  }
}

/// Personal Document Validating route - Validação de documento em progresso
@TypedGoRoute<PersonalDocumentValidatingRoute>(path: '/onboarding/personal_document/validating')
@immutable
class PersonalDocumentValidatingRoute extends GoRouteData with $PersonalDocumentValidatingRoute {
  const PersonalDocumentValidatingRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const PersonalDocumentValidatingScreen();
  }
}

/// Personal Document Validating Error route - Erro na validação do documento
@TypedGoRoute<PersonalDocumentValidatingErrorRoute>(path: '/onboarding/personal_document/validating/error')
@immutable
class PersonalDocumentValidatingErrorRoute extends GoRouteData with $PersonalDocumentValidatingErrorRoute {
  const PersonalDocumentValidatingErrorRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const DocumentValidatedErrorScreen();
  }
}

/// Personal Document Validating Success route - Sucesso na validação do documento
@TypedGoRoute<PersonalDocumentValidatingSuccessRoute>(path: '/onboarding/personal_document/validating/success')
@immutable
class PersonalDocumentValidatingSuccessRoute extends GoRouteData with $PersonalDocumentValidatingSuccessRoute {
  const PersonalDocumentValidatingSuccessRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const DocumentValidatedSuccessScreen();
  }
}

/// Face Recognition route - Reconhecimento facial
@TypedGoRoute<FaceRecognitionRoute>(path: '/onboarding/personal_document/face_recognition')
@immutable
class FaceRecognitionRoute extends GoRouteData with $FaceRecognitionRoute {
  const FaceRecognitionRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const FaceRecognitionScreen();
  }
}

/// Face Recognition Error route - Erro no reconhecimento facial
@TypedGoRoute<FaceRecognitionErrorRoute>(path: '/onboarding/personal_document/face_recognition/error')
@immutable
class FaceRecognitionErrorRoute extends GoRouteData with $FaceRecognitionErrorRoute {
  const FaceRecognitionErrorRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const FaceRecognitionValidationError();
  }
}

/// Personal Resume route - Resumo pessoal
@TypedGoRoute<PersonalResumeRoute>(path: '/onboarding/personal_document/resume')
@immutable
class PersonalResumeRoute extends GoRouteData with $PersonalResumeRoute {
  const PersonalResumeRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const PersonResumeScreen();
  }
}

/// Legal Resume route - Resumo da pessoa jurídica
@TypedGoRoute<LegalResumeRoute>(path: '/onboarding/legal_person/legal_resume')
@immutable
class LegalResumeRoute extends GoRouteData with $LegalResumeRoute {
  const LegalResumeRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const LegalResumeScreen();
  }
}

/// Edit Enterprise Address route - Editar endereço da empresa
@TypedGoRoute<EditEnterpriseAddressRoute>(path: '/onboarding/legal_person/legal_resume/edit_enterprise_address')
@immutable
class EditEnterpriseAddressRoute extends GoRouteData with $EditEnterpriseAddressRoute {
  const EditEnterpriseAddressRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SelectOpeningCityScreen();
  }
}

/// Edit Enterprise Address Verification route - Verificação do endereço da empresa
@TypedGoRoute<EditEnterpriseAddressVerificationRoute>(path: '/onboarding/legal_person/legal_resume/edit_enterprise_address/verification')
@immutable
class EditEnterpriseAddressVerificationRoute extends GoRouteData with $EditEnterpriseAddressVerificationRoute {
  const EditEnterpriseAddressVerificationRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SelectPhysicalAddressScreenVerification();
  }
}
