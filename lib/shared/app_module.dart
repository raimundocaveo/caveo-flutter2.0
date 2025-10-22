import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/domain/entities/user_profile.dart';
import '../features/automatic_transfer/data/repositories/repository.dart';
import '../features/automatic_transfer/viewmodel/automatic_transfer_viewmodel.dart';
import '../features/banking/tax_simulator/FAQ/components/contact_button_viewmodel.dart';
import '../features/banking/tax_simulator/tax_simulator_view_model.dart';
import '../features/business_payers/providers/payer_provider.dart';
import '../features/invoice/providers/invoice_provider.dart';
import '../features/net_income/providers/net_income_provider.dart';
import '../features/terms/providers/terms_providers.dart';
import '../features/v2/onboarding/providers/onboarding_providers.dart';
import '../support/utils/push_notification.dart';
import 'caveo_app.dart';
import 'models/myself_model.dart';
import 'providers/home_app_provider.dart';
import 'repositories/apiclient.dart';
import 'services/address/address-service-impl.dart';
import 'services/address/address-service.dart';
import 'services/auth_service.dart';
import 'services/cliente_service.dart';
import 'services/empresa_service.dart';
import 'services/event_analytics/event_analytics.dart';
import 'services/event_analytics/mixpanel_event_analytics.dart';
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
        Provider<EventAnalytics>(create: (_) => MixPanelEventAnalytics()),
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
        ChangeNotifierProvider<UserProfile>(
          create: (context) => UserProfile(
            acceptedTermsOfUse: false,
            hasSubscription: false,
            hasScheduling: false,
            avatarUrl:
                'https://caveo-production.s3.amazonaws.com/AVATARDEFAULT.png',
            businessProfile: BusinessProfile.companyOpening,
            cadastralStatus: 0,
            cpf: '-',
            email: '-',
            documentsCollected: true,
            enterprises: [],
            isFromSaoPaulo: false,
            name: '-',
            phone: '-',
            pendingTaxes: 0,
            userDocument: '-',
            userId: '-1',
            crm: '-',
          ),
          lazy: true,
        ),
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
          create: (context) => ContactButtonViewModel(),
        ),
        ...OnboardingProviders().execute(),
        ...TermsProviders().execute(),
        Provider<GetAutomaticTransferConfigRepository>(
          create: (context) => GetAutomaticTransferConfigRepositoryImpl(
            client: AsyncHttpClient(type: HttpClientType.bankingAccounts),
          ),
        ),
        Provider<SaveAutomaticTransferConfigRepository>(
          create: (context) => SaveAutomaticTransferConfigRepositoryImpl(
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
                context.read<SaveAutomaticTransferConfigRepository>(),
            getAutomaticTransferConfig:
                context.read<GetAutomaticTransferConfigRepository>(),
            invoiceToBeReceivedRepository:
                context.read<InvoiceToBeReceivedRepository>(),
          ),
        ),
        ...NetIncomeProvider().execute(),
        ...PayerProvider().execute(),
        ...InvoiceProviders().execute()
      ],
      child: const CaveoApp(),
    );
  }
}
