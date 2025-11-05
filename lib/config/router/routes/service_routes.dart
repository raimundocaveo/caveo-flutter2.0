import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../features/services/di/service_factory.dart';
import '../../../models/editable_form_arguments.dart';
import '../../../shared/models/servico_model.dart';

part 'service_routes.g.dart';

/// Rotas de serviços médicos
class ServiceRoutes {
  static const serviceList = '/services';
  static const serviceType = '/services/type';
  static const serviceMedicalDuty = '/services/medical-duty';
  static const serviceDescription = '/services/description';
  static const serviceObservation = '/services/observation';
  static const servicePrice = '/services/price';
  static const patient = '/services/patient';
  static const insurance = '/services/insurance';
  static const selectColor = '/services/select-color';
  static const serviceReview = '/services/review';
  static const monthlyServices = '/services/monthly';

  static final routes = [
    ...$appRoutes,
  ];
}

/// Service List route - Lista de serviços
@TypedGoRoute<ServiceListRoute>(path: '/services')
@immutable
class ServiceListRoute extends GoRouteData with $ServiceListRoute {
  const ServiceListRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ServiceFactory.serviceList();
  }
}

/// Service Type route - Tipo de serviço
@TypedGoRoute<ServiceTypeRoute>(path: '/services/type')
@immutable
class ServiceTypeRoute extends GoRouteData with $ServiceTypeRoute {
  const ServiceTypeRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ServiceFactory.serviceType();
  }
}

/// Service Medical Duty route - Plantão médico
/// Nota: Esta rota usa `extra` para passar Servico
@TypedGoRoute<ServiceMedicalDutyRoute>(path: '/services/medical-duty')
@immutable
class ServiceMedicalDutyRoute extends GoRouteData with $ServiceMedicalDutyRoute {
  const ServiceMedicalDutyRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final service = state.extra as Servico;
    return ServiceFactory.serviceMedicalDutyType(service: service);
  }
}

/// Service Description route - Descrição do serviço
/// Nota: Esta rota usa `extra` para passar Servico
@TypedGoRoute<ServiceDescriptionRoute>(path: '/services/description')
@immutable
class ServiceDescriptionRoute extends GoRouteData with $ServiceDescriptionRoute {
  const ServiceDescriptionRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final service = state.extra as Servico;
    return ServiceFactory.serviceDescription(service: service);
  }
}

/// Service Observation route - Observação do serviço
/// Nota: Esta rota usa `extra` para passar EditableFormArgument`<`Servico`>` 
@TypedGoRoute<ServiceObservationRoute>(path: '/services/observation')
@immutable
class ServiceObservationRoute extends GoRouteData with $ServiceObservationRoute {
  const ServiceObservationRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final arguments = state.extra as EditableFormArgument<Servico>;
    return ServiceFactory.serviceObservation(arguments);
  }
}

/// Service Price route - Preço do serviço
/// Nota: Esta rota usa `extra` para passar EditableFormArgument`<`Servico`>`
@TypedGoRoute<ServicePriceRoute>(path: '/services/price')
@immutable
class ServicePriceRoute extends GoRouteData with $ServicePriceRoute {
  const ServicePriceRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final arguments = state.extra as EditableFormArgument<Servico>;
    return ServiceFactory.servicePrice(serviceArguments: arguments);
  }
}

/// Patient route - Paciente
/// Nota: Esta rota usa `extra` para passar Servico
@TypedGoRoute<PatientRoute>(path: '/services/patient')
@immutable
class PatientRoute extends GoRouteData with $PatientRoute {
  const PatientRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final service = state.extra as Servico;
    return ServiceFactory.patient(service: service);
  }
}

/// Insurance route - Convênio
/// Nota: Esta rota usa `extra` para passar Servico
@TypedGoRoute<InsuranceRoute>(path: '/services/insurance')
@immutable
class InsuranceRoute extends GoRouteData with $InsuranceRoute {
  const InsuranceRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final service = state.extra as Servico;
    return ServiceFactory.insurance(service: service);
  }
}

/// Select Color route - Seleção de cor do plantão
/// Nota: Esta rota usa `extra` para passar EditableFormArgument`<`Servico`>`
@TypedGoRoute<SelectColorRoute>(path: '/services/select-color')
@immutable
class SelectColorRoute extends GoRouteData with $SelectColorRoute {
  const SelectColorRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final service = state.extra as EditableFormArgument<Servico>;
    return ServiceFactory.selectColorMedicalDuty(service: service);
  }
}

/// Service Review route - Revisão do serviço
/// Nota: Esta rota usa `extra` para passar EditableFormArgument`<`Servico`>`
@TypedGoRoute<ServiceReviewRoute>(path: '/services/review')
@immutable
class ServiceReviewRoute extends GoRouteData with $ServiceReviewRoute {
  const ServiceReviewRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final serviceArguments = state.extra as EditableFormArgument<Servico>;
    return ServiceFactory.serviceReview(service: serviceArguments);
  }
}
