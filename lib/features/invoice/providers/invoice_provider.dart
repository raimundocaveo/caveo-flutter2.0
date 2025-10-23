import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import '../../../core/domain/entities/user_profile.dart';
import '../../../shared/services/v2/async_http_client.dart';
import '../../business_payers/data/repository/get_business_payer_list_repository.dart';
import '../../business_payers/data/repository/get_business_payer_list_repository_impl.dart';
import '../../auth/services/auth_storage.dart';
import '../../business_payers/ui/view_model/business_payer_viewmodel.dart';
import '../../natural_person_payers/data/repository/get_natural_person_payer_repository.dart';
import '../../natural_person_payers/data/repository/get_personal_payer_repository_impl.dart';
import '../../natural_person_payers/ui/view_model/natural_person_payer_viewmodel.dart';
import '../../payer/ui/data/repository/delete_payer_repository.dart';
import '../../payer/ui/data/repository/delete_payer_repository_impl.dart';
import '../../payer/ui/data/repository/get_payer_repository.dart';
import '../../payer/ui/data/repository/get_payer_repository_impl.dart';
import '../data/repository/cancel_invoice_repository.dart';
import '../data/repository/cancel_invoice_repository_impl.dart';
import '../data/repository/create_invoice_repository.dart';
import '../data/repository/create_invoice_repository_impl.dart';
import '../data/repository/get_allowed_cities_repository.dart';
import '../data/repository/get_allowed_cities_repository_impl.dart';
import '../data/repository/get_invoice_list_repository.dart';
import '../data/repository/get_invoice_list_repository_impl.dart';
import '../data/repository/get_invoice_repository.dart';
import '../data/repository/get_invoice_repository_impl.dart';
import '../data/repository/get_most_recent_issue_invoice_repository.dart';
import '../data/repository/get_most_recent_issue_invoice_repository_impl.dart';
import '../data/repository/send_invoice_communication_repository.dart';
import '../data/repository/send_invoice_communication_repository_impl.dart';
import '../data/repository/update_invoice_repository.dart';
import '../data/repository/update_invoice_repository_impl.dart';
import '../data/services/cancel_invoice_gateway.dart';
import '../data/services/cancel_invoice_gateway_impl.dart';
import '../data/services/create_invoice_gateway.dart';
import '../data/services/create_invoice_gateway_impl.dart';
import '../data/services/get_invoice_gateway.dart';
import '../data/services/get_invoice_gateway_impl.dart';
import '../data/services/invoice_gateway.dart';
import '../data/services/invoice_gateway_impl.dart';
import '../data/services/update_invoice_gateway.dart';
import '../data/services/update_invoice_gateway_impl.dart';
import '../domain/entities/invoice.dart';
import '../ui/viewmodel/invoice_detail_viewmodel.dart';
import '../ui/viewmodel/invoice_form_viewmodel.dart';
import '../ui/viewmodel/invoice_viewmodel.dart';

class InvoiceProviders {
  List<SingleChildWidget> execute() {
    return [
      Provider<InvoiceGateway>(
        create: (context) => InvoiceGatewayImpl(
          httpClient: AsyncHttpClient(
            type: HttpClientType.accountingService,
            authStorage: context.read<AuthStorage>(),
          ),
        ),
      ),
      Provider<GetMostRecentIssueInvoiceRepository>(
        create: (context) => GetMostRecentIssueInvoiceRepositoryImpl(
          gateway: context.read<InvoiceGateway>(),
        ),
      ),
      Provider<GetMostRecentIssueInvoiceRepository>(
        create: (context) => GetMostRecentIssueInvoiceRepositoryImpl(
          gateway: context.read<InvoiceGateway>(),
        ),
      ),
      Provider<GetInvoiceListRepository>(
        create: (context) => GetInvoiceListImpl(
          gateway: context.read<InvoiceGateway>(),
        ),
      ),
      Provider<CreateInvoiceGateway>(
        create: (context) => CreateInvoiceGatewayImpl(
          httpClient: AsyncHttpClientAccountingService(
            authStorage: context.read<AuthStorage>(),
          ),
        ),
      ),
      Provider<CreateInvoiceRepository>(
        create: (context) => CreateInvoiceRepositoryImpl(
          createInvoiceGateway: context.read<CreateInvoiceGateway>(),
        ),
      ),
      Provider<UpdateInvoiceGateway>(
        create: (context) => UpdateInvoiceGatewayImpl(
          httpClient: AsyncHttpClient(
            type: HttpClientType.accountingService,
            authStorage: context.read<AuthStorage>(),
          ),
        ),
      ),
      Provider<UpdateInvoiceRepository>(
        create: (context) => UpdateInvoiceRepositoryImpl(
          updateInvoiceGateway: context.read<UpdateInvoiceGateway>(),
        ),
      ),
      ChangeNotifierProvider<InvoiceFormViewModel>(
        create: (context) => InvoiceFormViewModel(
          invoice: InvoiceEntity.empty(context.read<UserProfile>()),
          userProfile: context.read<UserProfile>(),
          createInvoiceRepository: context.read<CreateInvoiceRepository>(),
          updateInvoiceRepository: context.read<UpdateInvoiceRepository>(),
        ),
      ),
      Provider<GetAllowedCitiesRepository>(
        create: (context) => GetAllowedCitiesRepositoryImpl(
          AsyncHttpClient(
            type: HttpClientType.accountingService,
            authStorage: context.read<AuthStorage>(),
          ),
        ),
      ),
      ChangeNotifierProvider<InvoiceViewModel>(
        create: (context) => InvoiceViewModel(
          mostRecentIssueInvoiceUseCase:
              context.read<GetMostRecentIssueInvoiceRepository>(),
          getInvoiceListUseCase: context.read<GetInvoiceListRepository>(),
          createInvoiceRepository: context.read<CreateInvoiceRepository>(),
          userProfile: context.read<UserProfile>(),
          getAllowedCitiesRepository:
              context.read<GetAllowedCitiesRepository>(),
        ),
      ),
      Provider<GetPayerRepository>(
        create: (context) => GetPayerRepositoryImpl(
          AsyncHttpClient(
              type: HttpClientType.accountingService,
              authStorage: context.read<AuthStorage>()),
        ),
      ),
      Provider<GetBusinessPayerListRepository>(
        create: (context) => GetBusinessPayerListRepositoryImpl(
          AsyncHttpClient(
            type: HttpClientType.accountingService,
            authStorage: context.read<AuthStorage>(),
          ),
        ),
      ),
      Provider<DeletePayerRepository>(
        create: (context) => DeletePayerRepositoryImpl(
          AsyncHttpClient(
            type: HttpClientType.accountingService,
            authStorage: context.read<AuthStorage>(),
          ),
        ),
      ),
      Provider<GetBusinessPayerListRepository>(
        create: (context) => GetBusinessPayerListRepositoryImpl(
          AsyncHttpClient(
            type: HttpClientType.accountingService,
            authStorage: context.read<AuthStorage>(),
          ),
        ),
      ),
      ChangeNotifierProvider<BusinessPayerViewModel>(
        create: (context) => BusinessPayerViewModel(
          getBusinessPayerRepository:
              context.read<GetBusinessPayerListRepository>(),
          getBusinessPayerDetailRepository: context.read<GetPayerRepository>(),
          userProfile: context.read<UserProfile>(),
          deletePayerRepository: context.read<DeletePayerRepository>(),
        ),
      ),
      Provider<GetNaturalPersonPayerRepository>(
        create: (context) => GetPersonalPayerRepositoryImpl(
          AsyncHttpClient(
            type: HttpClientType.accountingService,
            authStorage: context.read<AuthStorage>(),
          ),
        ),
      ),
      Provider<GetPayerRepository>(
        create: (context) => GetPayerRepositoryImpl(
          AsyncHttpClient(
              type: HttpClientType.accountingService,
              authStorage: context.read<AuthStorage>()),
        ),
      ),
      ChangeNotifierProvider<PersonalPayerViewModel>(
        create: (context) => PersonalPayerViewModel(
          getPersonalPayerRepository:
              context.read<GetNaturalPersonPayerRepository>(),
          userProfile: context.read<UserProfile>(),
          getPayerRepository: context.read<GetPayerRepository>(),
        ),
      ),
      Provider<GetInvoiceGateway>(
        create: (context) => GetInvoiceGatewayImpl(
          httpClient: AsyncHttpClient(
            type: HttpClientType.accountingService,
            authStorage: context.read<AuthStorage>(),
          ),
        ),
      ),
      Provider<GetInvoiceRepository>(
        create: (context) => GetInvoiceRepositoryImpl(
          userProfile: context.read<UserProfile>(),
          gateway: context.read<GetInvoiceGateway>(),
        ),
      ),
      Provider<CancelInvoiceGateway>(
        create: (context) => CancelInvoiceGatewayImpl(
          client: AsyncHttpClient(
            type: HttpClientType.accountingService,
            authStorage: context.read<AuthStorage>(),
          ),
        ),
      ),
      Provider<CancelInvoiceRepository>(
        create: (context) => CancelInvoiceRepositoryImpl(
          gateway: context.read<CancelInvoiceGateway>(),
        ),
      ),
      Provider<SendInvoiceCommunicationRepository>(
        create: (context) => SendInvoiceCommunicationRepositoryImpl(
          AsyncHttpClient(
            type: HttpClientType.accountingService,
            authStorage: context.read<AuthStorage>(),
          ),
        ),
      ),
      ChangeNotifierProvider<InvoiceDetailViewModel>(
        create: (context) => InvoiceDetailViewModel(
          getInvoiceRepository: context.read<GetInvoiceRepository>(),
          cancelInvoiceRepository: context.read<CancelInvoiceRepository>(),
          userProfile: context.read<UserProfile>(),
          sendInvoiceCommunicationRepository:
              context.read<SendInvoiceCommunicationRepository>(),
        ),
      ),
    ];
  }
}
