import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../api/routes/client_routes.dart';
import '../../api/routes/enterprise_routes.dart';
import '../../api/routes/invoices_routes.dart';
import '../../api/routes/profile_routes.dart';
import '../../api/routes/query_tools_routes.dart';
import '../../api/routes/services_routes.dart';
import '../../api/routes/taxes_routes.dart';
import '../../models/date_range.dart';
import '../../models/editable_form_arguments.dart';
import '../../models/invoice.dart';
import '../../support/remote_config/remote_config_provider.dart';
import '../../support/utils/constants.dart';
import '../../support/utils/localize.dart';
import '../banking/use_cases/get_user_profile_use_case.dart';
import '../banking/use_cases/tax_simulator_use_case.dart';
import '../banking/use_cases/tax_simulator_without_billing_use_case.dart';
import '../client_flow/use_cases/update_client_use_case.dart';
import '../digital_certificate/use_cases/validate_digital_certificate_use_case.dart';
import '../menu/use_cases/stop_billing_use_case.dart';
import '../profile/uses_cases/profile_use_case.dart';
import 'billing_date/invoice_date_view_controller.dart';
import 'billing_date/invoice_date_view_model.dart';
import 'invoice_address/invoice_address_view_controller.dart';
import 'invoice_address/invoice_address_view_model.dart';
import 'invoice_address_search/invoice_address_search_view_controller.dart';
import 'invoice_address_search/invoice_address_search_view_model.dart';
import 'invoice_amount/invoice_amount_view_controller.dart';
import 'invoice_amount/invoice_amount_view_model.dart';
import 'invoice_description/invoice_description_view_controller.dart';
import 'invoice_description/invoice_description_view_model.dart';
import 'invoice_details/invoice_details_view_controller.dart';
import 'invoice_details/invoice_details_view_model.dart';
import 'invoice_list/invoice_list_view_controller.dart';
import 'invoice_list/invoice_list_view_model.dart';
import 'invoice_list/montlhy_invoices/monthly_invoices_view_controller.dart';
import 'invoice_list/montlhy_invoices/monthly_invoices_view_model.dart';
import 'service_listing/service_listing_view_controller.dart';
import 'service_listing/service_listing_view_model.dart';
import 'use_cases/create_invoice_use_case.dart';
import 'use_cases/delete_invoice_use_case.dart';
import 'use_cases/get_city_by_state_use_case.dart';
import 'use_cases/get_city_id_use_case.dart';
import 'use_cases/get_invoices_by_month_use_case.dart';
import 'use_cases/get_invoices_use_case.dart';
import 'use_cases/get_provisioned_invoice_use_case.dart';
import 'use_cases/get_recent_invoices_use_case.dart';
import 'use_cases/get_services_use_case.dart';
import 'use_cases/get_state_use_case.dart';
import 'use_cases/get_states_use_case.dart';
import 'use_cases/post_resendemail_use_case.dart';

class InvoiceFactory {
  static const String invoiceListRoute = '/invoice_list';
  static const String serviceListingRoute = '/service_listing';
  static const String invoiceAmountRoute = '/invoice_amount';
  static const String invoiceDescriptionRoute = '/invoice_desciption';
  static const String invoiceDescriptionEditRoute = '/invoice_desciption_edit';
  static const String invoiceDetailsRoute = '/invoice_details';
  static const String monthlyInvoicesRoute = '/monthly_invoices';
  static const String invoiceAddressRoute = '/invoice_address';
  static const String invoiceAddressSearchRoute = '/invoice_address_search';

  static StatefulWidget selectBillingDate(
      {required EditableFormArgument<Invoice> argumentsInvoiceDate}) {
    final viewModel =
        InvoiceDateViewModel(argumentsInvoiceDate: argumentsInvoiceDate);

    return InvoiceDateViewController(viewModel: viewModel);
  }

  static StatefulWidget invoiceList() {
    final profileRoutes = ProfileRoutes();
    final invoiceRoutes = InvoicesRoutes();
    final enterpriseRoutes = EnterpriseRoutes();
    final profileUseCase = ProfileUseCase(routes: profileRoutes);
    final getInvoicesUseCase = GetInvoicesByMonthUseCase(routes: invoiceRoutes);
    final stopBillingUseCase = StopBillingUserUseCase(routes: enterpriseRoutes);
    final getRecentInvoicesUseCase =
        GetRecentInvoicesUseCase(routes: invoiceRoutes);
    final remoteConfig = RemoteConfigProvider.instance;
    final validateDigitalCertificateUseCase =
        ValidateDigitalCertificateUseCase(remoteConfig);

    final viewModel = InvoiceListViewModel(
      invoiceByMonthUseCase: getInvoicesUseCase,
      stopBillingUseCase: stopBillingUseCase,
      profileUserCase: profileUseCase,
      getRecentInvoicesUseCase: getRecentInvoicesUseCase,
      validateDigitalCertificateUseCase: validateDigitalCertificateUseCase,
    );

    final key = kDebugMode ? UniqueKey() : null;

    return InvoiceListViewControlle(key: key, viewModel: viewModel);
  }

  static StatefulWidget serviceListing({required Invoice invoice}) {
    final servicesRoutes = ServicesRoutes();
    final getServicesUseCase = GetServicesUseCase(routes: servicesRoutes);
    final viewModel = ServiceListingViewModel(
        invoice: invoice, getServicesUseCase: getServicesUseCase);

    return ServiceListingViewController(
        key: Constants.debugUniqueKey, viewModel: viewModel);
  }

  static StatefulWidget invoiceAmount(
      {required EditableFormArgument<Invoice> arguments}) {
    final clientRoutes = ClientRoutes();

    final updateClientUseCase = UpdateClientUseCase(routes: clientRoutes);

    final viewModel = InvoiceAmountViewModel(
      invoice: arguments.value,
      isEditable: arguments.isEditable,
      updateClientUseCase: updateClientUseCase,
      taxSimulatorUseCase: TaxSimulatorUseCase(routes: TaxesRoutes()),
      getUserProfileUseCase: GetUserProfileUseCase(routes: ProfileRoutes()),
    );

    return InvoiceAmountViewController(
        key: Constants.debugUniqueKey, viewModel: viewModel);
  }

  static StatefulWidget monthlyInvoices({required DateRange dateRange}) {
    final l10n = Localize.instance.l10n;
    final routes = InvoicesRoutes();
    final getInvoicesUseCase = GetInvoicesUseCase(routes: routes);
    final viewModel = MonthlyInvoicesViewModel(
      dateRange: dateRange,
      getInvoicesUseCase: getInvoicesUseCase,
      l10n: l10n,
    );
    return MonthlyInvoicesViewController(
      key: Constants.debugUniqueKey,
      viewModel: viewModel,
    );
  }

  static StatefulWidget invoiceDescription({required Invoice invoice}) {
    final clientRoutes = ClientRoutes();
    final l10n = Localize.instance.l10n;

    final updateClientUseCase = UpdateClientUseCase(routes: clientRoutes);

    final viewModel = InvoiceDescriptionViewModel(
      l10n: l10n,
      invoice: invoice,
      updateClientUseCase: updateClientUseCase,
    );

    return InvoiceDescriptionViewController(
        key: Constants.debugUniqueKey, viewModel: viewModel);
  }

  static StatefulWidget invoiceDescriptionEdit(
      {required EditableFormArgument<Invoice> arguments}) {
    final clientRoutes = ClientRoutes();
    final l10n = Localize.instance.l10n;

    final updateClientUseCase = UpdateClientUseCase(routes: clientRoutes);

    final viewModel = InvoiceDescriptionViewModel(
      l10n: l10n,
      invoice: arguments.value,
      updateClientUseCase: updateClientUseCase,
    );

    return InvoiceDescriptionViewController(
        key: Constants.debugUniqueKey, viewModel: viewModel);
  }

  static StatefulWidget invoiceDetails({required Invoice invoice}) {
    final l10n = Localize.instance.l10n;
    final profileRoutes = ProfileRoutes();
    final profileUseCase = ProfileUseCase(routes: profileRoutes);
    final invoiceRoutes = InvoicesRoutes();
    final scrollController = ScrollController();
    final remoteConfig = RemoteConfigProvider.instance;
    final createInvoiceUseCase = CreateInvoiceUseCase(routes: invoiceRoutes);
    final deleteInvoiceUseCase = DeleteInvoiceUseCase(routes: invoiceRoutes);
    final validateDigitalCertificateUseCase =
        ValidateDigitalCertificateUseCase(remoteConfig);
    final invoicesUseCase = GetInvoicesUseCase(routes: invoiceRoutes);

    final getProvisionedInvoiceTributesUseCase =
        GetProvisionedInvoiceTributesUseCase(
      routes: invoiceRoutes,
      remoteConfig: remoteConfig,
    );

    final viewModel = InvoiceDetailsViewModel(
        l10n: l10n,
        invoice: invoice,
        remoteConfig: remoteConfig,
        scrollController: scrollController,
        deleteInvoiceUseCase: deleteInvoiceUseCase,
        createInvoiceUseCase: createInvoiceUseCase,
        profileUseCase: profileUseCase,
        validateDigitalCertificateUseCase: validateDigitalCertificateUseCase,
        invoicesUseCase: invoicesUseCase,
        getProvisionedInvoiceTributesUseCase:
            getProvisionedInvoiceTributesUseCase,
        resendEmailUseCase: ResendEmailUseCase(routes: invoiceRoutes));

    return InvoiceDetailsViewController(
        key: Constants.debugUniqueKey, viewModel: viewModel);
  }

  static StatefulWidget invoiceAddress({required Invoice invoice}) {
    final l10n = Localize.instance.l10n;
    final queryToolsRoutes = QueryToolsRoutes();
    final getStateUseCase = GetStateUseCase(routes: queryToolsRoutes);
    final getCityByStateUseCase =
        GetCityByStateUseCase(routes: queryToolsRoutes);
    final getCityByIdUseCase = GetCityByIdUseCase(routes: queryToolsRoutes);

    final viewModel = InvoiceAddressViewModel(
      l10n: l10n,
      invoice: invoice,
      getStateUseCase: getStateUseCase,
      getCityByStateUseCase: getCityByStateUseCase,
      getCityByIdUseCase: getCityByIdUseCase,
    );

    return InvoiceAddressViewController(
        key: Constants.debugUniqueKey, viewModel: viewModel);
  }

  static StatefulWidget invoiceAddressSearch({required Invoice invoice}) {
    final l10n = Localize.instance.l10n;
    final queryToolsRoutes = QueryToolsRoutes();
    final getStatesUseCase = GetStatesUseCase(routes: queryToolsRoutes);
    final getCityByStateUseCase =
        GetCityByStateUseCase(routes: queryToolsRoutes);

    final viewModel = InvoiceAddressSearchViewModel(
      l10n: l10n,
      invoice: invoice,
      getStatesUseCase: getStatesUseCase,
      getCityByStateUseCase: getCityByStateUseCase,
    );

    return InvoiceAddressSearchViewController(
        key: Constants.debugUniqueKey, viewModel: viewModel);
  }
}
