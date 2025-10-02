import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../features/automatic_transfer/data/repositories/get_configs.dart';
import '../features/automatic_transfer/data/repositories/get_configs_impl.dart';
import '../features/automatic_transfer/data/repositories/save_automatic_transfer_config.dart';
import '../features/automatic_transfer/data/repositories/save_automatic_transfer_config_impl.dart';
import '../features/automatic_transfer/data/repositories/to_be_received.dart';
import '../features/automatic_transfer/data/repositories/to_be_received_impl.dart';
import '../features/automatic_transfer/viewmodel/automatic_transfer_viewmodel.dart';
import '../features/banking/tax_simulator/FAQ/components/contact_button_viewmodel.dart';
import '../features/banking/tax_simulator/tax_simulator_view_model.dart';
import '../features/terms/providers/terms_providers.dart';
import '../features/v2/onboarding/providers/onboarding_providers.dart';
import '../support/utils/push_notification.dart';
import 'caveo_app.dart';
import 'providers/home_app_provider.dart';
import 'repositories/apiclient.dart';
import 'services/address/address-service-impl.dart';
import 'services/address/address-service.dart';
import 'services/auth_service.dart';
import 'services/cliente_service.dart';
import 'services/empresa_service.dart';
import 'services/ferramenta_service.dart';
import 'services/servico_service.dart';
import 'services/storage_service.dart';
import 'services/v2/async_http_client.dart';
import 'services/virtual-office-contract/virtual-office-contract-service-impl.dart';
import 'services/virtual-office-contract/virtual-office-contract-service.dart';

class AppModule extends StatelessWidget {
  const AppModule({super.key});

  @override
  Widget build(context) {
    return MultiProvider(
      providers: [
        Provider<ApiClient>(create: (_) => ApiClient()),
        Provider<StorageService>(create: (_) => StorageService()),
        Provider<PushNotification>(create: (_) => PushNotification()),
        ChangeNotifierProvider(create: (_) => HomeAppProvider()),
        Provider<AuthService>(create: (context) {
          final client = Provider.of<ApiClient>(context, listen: false);
          return AuthService(client: client);
        }),
        ChangeNotifierProvider(create: (context) {
          final client = Provider.of<ApiClient>(context, listen: false);
          return ClienteService(client: client);
        }),
        ChangeNotifierProvider(create: (context) {
          final client = Provider.of<ApiClient>(context, listen: false);
          return ServicoService(client: client);
        }),
        ChangeNotifierProvider<EmpresaService>(
          create: (context) {
            final client = Provider.of<ApiClient>(context, listen: false);
            return EmpresaService(client: client);
          },
        ),
        Provider<FerramentaService>(create: (context) {
          final client = Provider.of<ApiClient>(context, listen: false);
          return FerramentaService(client: client);
        }),
        Provider<VirtualOfficeContractService>(
          create: (context) => VirtualOfficeContractServiceImpl(
            client: AsyncHttpClient(),
          ),
        ),
        Provider<AddressService>(
          create: (context) => AddressServiceImpl(
            client: AsyncHttpClient(type: null),
          ),
        ),
        Provider<TaxSimulatorViewModel>(
            create: (context) => TaxSimulatorViewModel()),
        Provider<ContactButtonViewModel>(
            create: (context) => ContactButtonViewModel()),
        ...OnboardingProviders().execute(),
        ...TermsProviders().execute(),
        Provider<GetAutomaticTransferConfig>(
          create: (context) => GetAutomaticTransferConfigImpl(
            client: AsyncHttpClient(type: HttpClientType.bankingAccounts),
          ),
        ),
        Provider<SaveAutomaticTransferConfig>(
          create: (context) => SaveAutomaticTransferConfigImpl(
            client: AsyncHttpClient(type: HttpClientType.bankingAccounts),
          ),
        ),
        Provider<InvoiceToBeReceivedRepository>(
          create: (context) => InvoiceToBeReceivedRepositoryImpl(
            httpClient: AsyncHttpClient(type: HttpClientType.accountingService),
          ),
        ),
        ChangeNotifierProvider<AutomaticTransferViewModel>(
          create: (context) => AutomaticTransferViewModel(
            saveAutomaticTransferConfig:
                context.read<SaveAutomaticTransferConfig>(),
            getAutomaticTransferConfig:
                context.read<GetAutomaticTransferConfig>(),
            invoiceToBeReceivedRepository:
                context.read<InvoiceToBeReceivedRepository>(),
          ),
        ),
      ],
      child: const CaveoApp(),
    );
  }
}
