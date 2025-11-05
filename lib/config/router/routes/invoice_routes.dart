import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../features/business_payers/ui/widgets/create/business_payer_create_feedback_screen.dart';
import '../../../features/business_payers/ui/widgets/create/business_payer_create_screen.dart';
import '../../../features/business_payers/ui/widgets/create/business_payer_email_screen.dart';
import '../../../features/business_payers/ui/widgets/create/business_payer_review_screen.dart';
import '../../../features/invoice/ui/widgets/create/invoice_amount_screen.dart';
import '../../../features/invoice/ui/widgets/create/invoice_description_screen.dart';
import '../../../features/invoice/ui/widgets/create/invoice_issue_date_screen.dart';
import '../../../features/invoice/ui/widgets/create/invoice_review_screen.dart';
import '../../../features/invoice/ui/widgets/details/invoice_details_screen.dart';
import '../../../features/invoice/ui/widgets/duplicate/invoice_duplicate_review_screen.dart';
import '../../../features/invoice/ui/widgets/edit/invoice_edit_review_screen.dart';
import '../../../features/invoice/ui/widgets/invoice_screen.dart';
import '../../../features/natural_person_payers/ui/widgets/create/natural_perso_payer_feedback_screen.dart';
import '../../../features/natural_person_payers/ui/widgets/create/natural_person_payer_address_screen.dart';
import '../../../features/natural_person_payers/ui/widgets/create/natural_person_payer_data_screen.dart';
import '../../../features/natural_person_payers/ui/widgets/create/natural_person_payer_resume_screen.dart';
import '../../../features/payer/ui/payer_screen.dart';
import '../../../features/service_provision_city/service_provision_address_allowed_screen.dart';
import '../../../features/service_provision_city/service_provision_city_screen.dart';

part 'invoice_routes.g.dart';

/// Rotas de faturas e pagadores
class InvoiceRoutes {
  static const invoice = '/invoice';
  static const invoiceValue = '/invoice/value';
  static const invoiceDescription = '/invoice/description';
  static const invoiceReview = '/invoice/review';
  static const invoiceIssueDate = '/invoice/issue-date';
  static const invoiceDetail = '/invoice/detail';
  static const invoiceEditReview = '/invoice/edit/review';
  static const invoiceDuplicateReview = '/invoice/duplicate/review';
  static const payer = '/payer';
  static const businessPayer = '/business/payer';
  static const businessPayerResume = '/business/payer/resume';
  static const businessPayerEmail = '/business/payer/email';
  static const businessPayerFeedback = '/business/payer/feedback';
  static const naturalPersonPayerData = '/personal/payer/data';
  static const naturalPersonPayerAddress = '/personal/payer/address';
  static const naturalPersonPayerResume = '/personal/payer/resume';
  static const naturalPersonPayerFeedback = '/personal/payer/feedback';
  static const serviceProvisionCity = '/service/provision/city';
  static const serviceProvisionAddressAllowed = '/service/provision/cities/allowed';

  static final routes = [
    ...$appRoutes,
  ];
}

/// Invoice route - Tela de faturas
@TypedGoRoute<InvoiceRoute>(path: '/invoice')
@immutable
class InvoiceRoute extends GoRouteData with $InvoiceRoute {
  const InvoiceRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const InvoiceScreen();
  }
}

/// Invoice Value route - Valor da fatura
@TypedGoRoute<InvoiceValueRoute>(path: '/invoice/value')
@immutable
class InvoiceValueRoute extends GoRouteData with $InvoiceValueRoute {
  const InvoiceValueRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const InvoiceAmountScreen();
  }
}

/// Invoice Description route - Descrição da fatura
@TypedGoRoute<InvoiceDescriptionRoute>(path: '/invoice/description')
@immutable
class InvoiceDescriptionRoute extends GoRouteData with $InvoiceDescriptionRoute {
  const InvoiceDescriptionRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const InvoiceDescriptionScreen();
  }
}

/// Invoice Review route - Revisão da fatura
@TypedGoRoute<InvoiceReviewRoute>(path: '/invoice/review')
@immutable
class InvoiceReviewRoute extends GoRouteData with $InvoiceReviewRoute {
  const InvoiceReviewRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const InvoiceReviewScreen();
  }
}

/// Invoice Issue Date route - Data de emissão da fatura
@TypedGoRoute<InvoiceIssueDateRoute>(path: '/invoice/issue-date')
@immutable
class InvoiceIssueDateRoute extends GoRouteData with $InvoiceIssueDateRoute {
  const InvoiceIssueDateRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const InvoiceIssueDateScreen();
  }
}

/// Invoice Detail route - Detalhes da fatura
@TypedGoRoute<InvoiceDetailRoute>(path: '/invoice/detail')
@immutable
class InvoiceDetailRoute extends GoRouteData with $InvoiceDetailRoute {
  const InvoiceDetailRoute({this.id, this.emitSuccess});

  /// ID da invoice
  final String? id;

  /// Indica se a invoice foi emitida com sucesso
  final bool? emitSuccess;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const InvoiceDetailScreen();
  }
}

/// Invoice Edit Review route - Revisão de edição da fatura
@TypedGoRoute<InvoiceEditReviewRoute>(path: '/invoice/edit/review')
@immutable
class InvoiceEditReviewRoute extends GoRouteData with $InvoiceEditReviewRoute {
  const InvoiceEditReviewRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const InvoiceEditReviewScreen();
  }
}

/// Invoice Duplicate Review route - Revisão de duplicação da fatura
@TypedGoRoute<InvoiceDuplicateReviewRoute>(path: '/invoice/duplicate/review')
@immutable
class InvoiceDuplicateReviewRoute extends GoRouteData with $InvoiceDuplicateReviewRoute {
  const InvoiceDuplicateReviewRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const InvoiceDuplicateReviewScreen();
  }
}

/// Payer route - Tela de pagador
@TypedGoRoute<PayerRoute>(path: '/payer')
@immutable
class PayerRoute extends GoRouteData with $PayerRoute {
  const PayerRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const PayerScreen();
  }
}

/// Business Payer route - Criar pagador empresa
@TypedGoRoute<BusinessPayerRoute>(path: '/business/payer')
@immutable
class BusinessPayerRoute extends GoRouteData with $BusinessPayerRoute {
  const BusinessPayerRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const BusinessPayerCreateScreen();
  }
}

/// Business Payer Resume route - Resumo do pagador empresa
@TypedGoRoute<BusinessPayerResumeRoute>(path: '/business/payer/resume')
@immutable
class BusinessPayerResumeRoute extends GoRouteData with $BusinessPayerResumeRoute {
  const BusinessPayerResumeRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const BusinessPayerReviewScreen();
  }
}

/// Business Payer Email route - Email do pagador empresa
@TypedGoRoute<BusinessPayerEmailRoute>(path: '/business/payer/email')
@immutable
class BusinessPayerEmailRoute extends GoRouteData with $BusinessPayerEmailRoute {
  const BusinessPayerEmailRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const BusinessPayerEmailScreen();
  }
}

/// Business Payer Feedback route - Feedback do pagador empresa
@TypedGoRoute<BusinessPayerFeedbackRoute>(path: '/business/payer/feedback')
@immutable
class BusinessPayerFeedbackRoute extends GoRouteData with $BusinessPayerFeedbackRoute {
  const BusinessPayerFeedbackRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const BusinessPayerCreateFeedbackScreen();
  }
}

/// Natural Person Payer Data route - Dados do pagador pessoa física
@TypedGoRoute<NaturalPersonPayerDataRoute>(path: '/personal/payer/data')
@immutable
class NaturalPersonPayerDataRoute extends GoRouteData with $NaturalPersonPayerDataRoute {
  const NaturalPersonPayerDataRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const NaturalPersonPayerDataScreen();
  }
}

/// Natural Person Payer Address route - Endereço do pagador pessoa física
@TypedGoRoute<NaturalPersonPayerAddressRoute>(path: '/personal/payer/address')
@immutable
class NaturalPersonPayerAddressRoute extends GoRouteData with $NaturalPersonPayerAddressRoute {
  const NaturalPersonPayerAddressRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const NaturalPersonPayerAddressScreen();
  }
}

/// Natural Person Payer Resume route - Resumo do pagador pessoa física
@TypedGoRoute<NaturalPersonPayerResumeRoute>(path: '/personal/payer/resume')
@immutable
class NaturalPersonPayerResumeRoute extends GoRouteData with $NaturalPersonPayerResumeRoute {
  const NaturalPersonPayerResumeRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const PersonalPayerResumeScreen();
  }
}

/// Natural Person Payer Feedback route - Feedback do pagador pessoa física
@TypedGoRoute<NaturalPersonPayerFeedbackRoute>(path: '/personal/payer/feedback')
@immutable
class NaturalPersonPayerFeedbackRoute extends GoRouteData with $NaturalPersonPayerFeedbackRoute {
  const NaturalPersonPayerFeedbackRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const NaturalPersonPayerCreateFeedbackScreen();
  }
}

/// Service Provision City route - Cidade de prestação de serviço
@TypedGoRoute<ServiceProvisionCityRoute>(path: '/service/provision/city')
@immutable
class ServiceProvisionCityRoute extends GoRouteData with $ServiceProvisionCityRoute {
  const ServiceProvisionCityRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const ServiceProvisionCityScreen();
  }
}

/// Service Provision Address Allowed route - Endereços permitidos para prestação de serviço
@TypedGoRoute<ServiceProvisionAddressAllowedRoute>(path: '/service/provision/cities/allowed')
@immutable
class ServiceProvisionAddressAllowedRoute extends GoRouteData with $ServiceProvisionAddressAllowedRoute {
  const ServiceProvisionAddressAllowedRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const ServiceProvisionAddressAllowedScreen();
  }
}
