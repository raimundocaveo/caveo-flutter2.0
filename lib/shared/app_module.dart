import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/domain/entities/user_profile.dart';
import '../features/app_informations/data/repositories/app_informations_repository.dart';
import '../features/app_informations/data/repositories/app_informations_repository_impl.dart';
import '../features/auth/providers/auth_providers.dart';
import '../features/auth/services/auth_storage.dart';
import '../features/auth/services/auth_storage_impl.dart';
import '../features/banking/tax_simulator/FAQ/components/contact_button_viewmodel.dart';
import '../features/banking/tax_simulator/tax_simulator_view_model.dart';
import '../features/business_payers/providers/payer_provider.dart';
import '../features/invoice/providers/invoice_provider.dart';
import '../features/net_income/providers/net_income_provider.dart';
import '../features/splash/view_model/splash_viewmodel.dart';
import '../features/terms/providers/terms_providers.dart';
import '../features/terms/repositories/terms_repository.dart';
import '../features/user/data/repository/user_repository.dart';
import '../features/user/data/repository/user_repository_impl.dart';
import '../features/user/services/user_storage.dart';
import '../features/user/services/user_storage_impl.dart';
import '../features/v2/onboarding/providers/onboarding_providers.dart';
import '../support/utils/push_notification.dart';
import '../support/utils/session_manager.dart';
import 'caveo_app.dart';
import 'models/myself_model.dart';
import 'providers/home_app_provider.dart';
import 'repositories/apiclient.dart';
import 'repositories/nps_survicate_repository.dart';
import 'repositories/nps_survicate_repository_impl.dart';
import 'services/address/address_service.dart';
import 'services/address/address_service_impl.dart';
import 'services/auth_service.dart';
import 'services/cliente_service.dart';
import 'services/empresa_service.dart';
import 'services/event_analytics/event_analytics.dart';
import 'services/event_analytics/mixpanel_event_analytics.dart';
import 'services/ferramenta_service.dart';
import 'services/servico_service.dart';
import 'services/storage_service.dart';
import 'services/survicate/nps_survicate_service.dart';
import 'services/v2/async_http_client.dart';
import 'services/virtual_office_contract/virtual_office_contract_service.dart';
import 'services/virtual_office_contract/virtual_office_contract_service_impl.dart';
import 'use-cases/redirect_page_usecase.dart';

class AppModule extends StatelessWidget {
  const AppModule({super.key});

  @override
  Widget build(context) {
    return MultiProvider(
      providers: [
        Provider<SessionManagerProtocol>(
            create: (_) => SessionManager.instance),
        Provider<EventAnalytics>(create: (_) => MixPanelEventAnalytics()),
        Provider<ApiClient>(create: (_) => ApiClient()),
        Provider<StorageService>(
            create: (_) =>
                StorageService(SessionManager.instance.secureStorage)),
        Provider<AuthStorage>(
          create: (context) => AuthStorageImpl(context.read<StorageService>(),
              context.read<SessionManagerProtocol>()),
        ),
        Provider<UserStorage>(
          create: (context) => UserStorageImpl(context.read<StorageService>()),
        ),
        Provider<UserRepository>(
          create: (context) => UserRepositoryImpl(
            AsyncHttpClient(authStorage: context.read<AuthStorage>()),
          ),
        ),
        // ✅ Repositório e Service NPS/Survicate
        Provider<NpsSurveyRepository>(
          create: (context) => NpsSurvicateRepositoryImpl(
            client: AsyncHttpClientPainelAdmin(authStorage: context.read<AuthStorage>()),
          ),
        ),
        Provider<NpsSurvicateService>(
          create: (context) {
            final repository = context.read<NpsSurveyRepository>();
            NpsSurvicateService.initialize(repository);
            return NpsSurvicateService.instance;
          },
        ),
        ...TermsProviders().execute(),
        Provider<RedirectPageUseCase>(
          create: (context) => RedirectPageUseCase(
            context.read<AuthStorage>(),
            context.read<UserRepository>(),
            context.read<UserStorage>(),
            context.read<TermsRepository>(),
          ),
        ),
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
            id: 'usuario-nao-logado',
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
            client: AsyncHttpClient(authStorage: context.read<AuthStorage>()),
          ),
        ),
        Provider<AddressService>(
          create: (context) => AddressServiceImpl(
            client: AsyncHttpClient(
                type: null, authStorage: context.read<AuthStorage>()),
          ),
        ),
        Provider<TaxSimulatorViewModel>(
            create: (context) => TaxSimulatorViewModel()),
        Provider<ContactButtonViewModel>(
            create: (context) => ContactButtonViewModel()),
        Provider<AppInformationsRepository>(
          create: (context) => AppInformationsRepositoryImpl(
            client: AsyncHttpClient(
                type: HttpClientType.painelAdmin,
                authStorage: context.read<AuthStorage>()),
          ),
        ),
        Provider<SplashViewModel>(
          create: (context) => SplashViewModel(
            context.read<AuthStorage>(),
            context.read<RedirectPageUseCase>(),
            context.read<UserStorage>(),
            context.read<AppInformationsRepository>(),
          ),
        ),
        ...OnboardingProviders().execute(),
        ...authProviders,
        ...NetIncomeProvider().execute(),
        ...PayerProvider().execute(),
        ...InvoiceProviders().execute(),
        Provider<ContactButtonViewModel>(
          create: (context) => ContactButtonViewModel(),
        ),
      ],
      child: const CaveoApp(),
    );
  }
}
