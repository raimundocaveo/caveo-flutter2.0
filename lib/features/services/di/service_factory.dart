import 'package:caveo/features/services/use_cases/delete_service_use_case.dart';
import 'package:flutter/material.dart';

import '../../../api/routes/services_routes.dart';
import '../../../models/date_range.dart';
import '../../../models/editable_form_arguments.dart';
import '../../../shared/models/servico_model.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../insurance/insurance_view_controller.dart';
import '../insurance/insurance_view_model.dart';
import '../patient/patient_view_controller.dart';
import '../patient/patient_view_model.dart';
import '../select_color_medical_duty/select_color_medical_duty_view_controller.dart';
import '../select_color_medical_duty/select_color_medical_duty_view_model.dart';
import '../service_desciption/service_description_view_controller.dart';
import '../service_desciption/service_description_view_model.dart';
import '../service_list/monthly_services/monthly_services_view_controller.dart';
import '../service_list/monthly_services/monthly_services_view_model.dart';
import '../service_list/service_list_view_controller.dart';
import '../service_list/service_list_view_model.dart';
import '../service_medical_duty_type/service_medical_duty_type_view_controller.dart';
import '../service_medical_duty_type/service_medical_duty_type_view_model.dart';
import '../service_observation/service_observation_view_controller.dart';
import '../service_observation/service_observation_view_model.dart';
import '../service_price/service_price_view_controller.dart';
import '../service_price/service_price_view_model.dart';
import '../service_review/service_review_view_controller.dart';
import '../service_review/service_review_view_model.dart';
import '../service_type/service_type_view_controller.dart';
import '../service_type/service_type_view_model.dart';
import '../use_cases/create_service_use_case.dart';
import '../use_cases/create_suggetion_description_use_case.dart';
import '../use_cases/delete_suggetions_description_use_case.dart';
import '../use_cases/edit_service_use_case.dart';
import '../use_cases/get_recent_services_use_case.dart';
import '../use_cases/get_service_by_month_use_case.dart';
import '../use_cases/get_services_by_date_range_use_case.dart';
import '../use_cases/get_subtype_service_use_case.dart';
import '../use_cases/get_suggestions_description_use_case.dart';
import '../use_cases/get_type_service_use_case.dart';

class ServiceFactory {
  static const serviceTypeRoute = '/service_type';
  static const monthlyServicesRoute = '/monthly_services';
  static const serviceListRoute = '/service_list';
  static const serviceMedicalDutyRoute = '/service_medical_duty';
  static const serviceDescriptionRoute = '/service_description';
  static const selectColorRoute = '/select_color';
  static const serviceObservationRoute = '/service_observation';
  static const servicePriceRoute = '/service_price';
  static const patientRoute = '/service_patient';
  static const insuranceRoute = '/service_insurance';
  static const serviceReviewRoute = '/service_review';

  static StatefulWidget serviceList() {
    final serviceRoutes = ServicesRoutes();
    final l10n = Localize.instance.l10n;
    final getRecentServiceUseCase =
        GetRecentServiceUseCase(routes: serviceRoutes);

    final getServicesUseCase = GetServiceByMonthUseCase(routes: serviceRoutes);

    final viewModel = ServiceListViewModel(
      l10n: l10n,
      getRecentServiceUseCase: getRecentServiceUseCase,
      getServiceByMonthUseCase: getServicesUseCase,
    );

    return ServiceListViewController(viewModel: viewModel);
  }

  static StatefulWidget serviceType() {
    final serviceRoutes = ServicesRoutes();
    final getTypeServiceUseCase = GetTypeServiceUseCase(routes: serviceRoutes);
    final viewModel = ServiceTypeViewModel(
      getTypeServiceUseCase: getTypeServiceUseCase,
    );

    return ServiceTypeViewController(
        key: Constants.debugUniqueKey, viewModel: viewModel);
  }

  static StatefulWidget serviceDescription({required Servico service}) {
    final serviceRoutes = ServicesRoutes();
    final textEditingController = TextEditingController();
    final getServiceDescriptionsUseCase =
        GetSuggestionsDescriptionUseCase(routes: serviceRoutes);
    final createSuggestionDescriptionUseCase =
        CreateSuggetionDescriptionUseCase(routes: serviceRoutes);
    final deleteSuggestionDescriptionsUseCase =
        DeleteSuggestionsDescriptionUseCase(routes: serviceRoutes);
    final viewModel = ServiceDescriptionViewModel(
      service: service,
      textEditingController: textEditingController,
      getSuggetionsDescriptionUseCase: getServiceDescriptionsUseCase,
      createSuggestionDescriptionUseCase: createSuggestionDescriptionUseCase,
      deleteSuggestionsDescriptionUseCase: deleteSuggestionDescriptionsUseCase,
    );

    return ServiceDescriptionViewController(
        key: Constants.debugUniqueKey, viewModel: viewModel);
  }

  static StatefulWidget servicePrice(
      {required EditableFormArgument<Servico> serviceArguments}) {
    final viewModel = ServicePriceViewModel(serviceArguments: serviceArguments);
    return ServicePriceViewController(viewModel: viewModel);
  }

  static StatefulWidget serviceMedicalDutyType({required Servico service}) {
    final serviceRoutes = ServicesRoutes();
    final getServiceTypeDuty = GetSubtypeServiceUseCase(routes: serviceRoutes);

    final viewModel = ServiceDutyTypeViewModel(
      service: service,
      getServiceTypeDutyUseCase: getServiceTypeDuty,
    );

    return ServiceDutyTypeViewController(
      viewModel: viewModel,
      key: Constants.debugUniqueKey,
    );
  }

  static StatefulWidget serviceObservation(
      EditableFormArgument<Servico> serviceArguments) {
    final viewModel =
        ServiceObservationViewModel(serviceArguments: serviceArguments);
    return ServiceObservationViewController(viewModel: viewModel);
  }

  static StatefulWidget monthlyServices(DateRange dateRange) {
    final l10n = Localize.instance.l10n;
    final routes = ServicesRoutes();
    final getServices = GetServicesByDateRangeUseCase(routes: routes);

    final viewModel = MonthlyServicesViewModel(
      l10n: l10n,
      dateRange: dateRange,
      getServices: getServices,
    );
    return MonthlyServicesViewController(viewModel: viewModel);
  }

  static StatefulWidget selectColorMedicalDuty(
      {required EditableFormArgument<Servico> service}) {
    final l10n = Localize.instance.l10n;

    final viewModel = SelectColorMedicalDutyViewModel(
      service: service,
      l10n: l10n,
    );

    return SelectColorMedicalDutyViewController(
      viewModel: viewModel,
      key: Constants.debugUniqueKey,
    );
  }

  static StatefulWidget serviceReview(
      {required EditableFormArgument<Servico> service}) {
    final l10n = Localize.instance.l10n;
    final routes = ServicesRoutes();
    final createServiceUseCase = CreateServiceUseCase(routes: routes);
    final editServiceUseCase = EditServiceUseCase(routes: routes);
    final deleteServiceUseCase = DeleteServiceUseCase(routes: routes);
    final viewModel = ServiceReviewViewModel(
        l10n: l10n,
        service: service,
        createServiceUseCase: createServiceUseCase,
        editServiceUseCase: editServiceUseCase,
        deleteServiceUseCase: deleteServiceUseCase);

    return ServiceReviewViewController(viewModel: viewModel);
  }

  static StatefulWidget patient({required Servico service}) {
    final viewModel = PatientViewModel(service: service);

    return PatientViewController(viewModel: viewModel);
  }

  static StatefulWidget insurance({required Servico service}) {
    final serviceRoutes = ServicesRoutes();
    final getSubtypeServiceUseCase =
        GetSubtypeServiceUseCase(routes: serviceRoutes);
    final viewModel = InsuranceViewModel(
      service: service,
      getSubtypeServiceUseCase: getSubtypeServiceUseCase,
    );

    return InsuranceViewController(
        key: Constants.debugUniqueKey, viewModel: viewModel);
  }
}
