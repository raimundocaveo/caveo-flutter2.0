import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../core/domain/entities/user_profile.dart';
import '../../../shared/services/address/address-service.dart';
import '../../../shared/services/v2/async_http_client.dart';
import '../../auth/services/auth_storage.dart';
import '../../natural_person_payers/data/repository/create_natural_person_payer_repository.dart';
import '../../natural_person_payers/data/repository/create_natural_person_payer_repository_impl.dart';
import '../../natural_person_payers/ui/model/natural_person_payer_form_raw.dart';
import '../../natural_person_payers/ui/view_model/create_natural_person_payer_viewmodel.dart';
import '../../natural_person_payers/ui/view_model/edit_natural_person_payer_viewmodel.dart';
import '../../payer/ui/data/repository/check_payer_exist_repository.dart';
import '../../payer/ui/data/repository/check_payer_exist_repository_impl.dart';
import '../../payer/ui/data/repository/delete_payer_repository.dart';
import '../../payer/ui/data/repository/delete_payer_repository_impl.dart';
import '../../payer/ui/data/repository/edit_payer_repositor_impl.dart';
import '../../payer/ui/data/repository/edit_payer_repository.dart';
import '../../payer/ui/data/repository/get_payer_by_document_number_repository.dart';
import '../../payer/ui/data/repository/get_payer_by_document_number_repository_impl.dart';
import '../data/repository/consult_enterprise_data_impl.dart';
import '../data/repository/consult_enterprise_data_repository.dart';
import '../data/repository/create_enterprise_repository.dart';
import '../data/repository/create_enterprise_repository_impl.dart';
import '../ui/view_model/business_payer_edit_email_viewmodel.dart';
import '../ui/view_model/create_payer_viewmodel.dart';

class PayerProvider {
  List<SingleChildWidget> execute() {
    return [
      Provider<CheckPayerExistRepository>(
        create: (context) => CheckPayerExistRepositoryImpl(
          AsyncHttpClient(
            type: HttpClientType.accountingService,
            authStorage: context.read<AuthStorage>(),
          ),
        ),
      ),
      Provider<CreateEnterpriseRepository>(
        create: (context) => CreateEnterpriseRepositoryImpl(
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
      Provider<EditPayerRepository>(
        create: (context) => EditPayerRepositoryImpl(
          AsyncHttpClient(
            type: HttpClientType.accountingService,
            authStorage: context.read<AuthStorage>(),
          ),
        ),
      ),
      ChangeNotifierProvider<BusinessPayerEditEmailViewModel>(
        create: (context) => BusinessPayerEditEmailViewModel(
          repository: context.read<EditPayerRepository>(),
          userProfile: context.read<UserProfile>(),
        ),
      ),
      Provider<CreateNaturalPersonRepository>(
        create: (context) => CreateNaturalPersonRepositoryImpl(
          AsyncHttpClient(
            type: HttpClientType.accountingService,
            authStorage: context.read<AuthStorage>(),
          ),
        ),
      ),
      Provider<GetPayerByDocumentNumberRepository>(
        create: (context) => GetPayerByDocumentNumberRepositoryImpl(
          AsyncHttpClient(
            type: HttpClientType.accountingService,
            authStorage: context.read<AuthStorage>(),
          ),
        ),
      ),
      ChangeNotifierProvider<EditNaturalPersonPayerViewModel>(
        create: (context) => EditNaturalPersonPayerViewModel(
          repository: context.read<EditPayerRepository>(),
          userProfile: context.read<UserProfile>(),
        ),
      ),
      ChangeNotifierProvider<CreateNaturalPersonPayerViewModel>(
        create: (context) => CreateNaturalPersonPayerViewModel(
          addressService: context.read<AddressService>(),
          formEntity: NaturalPersonPayerFormEntityRaw.empty(),
          userProfile: context.read<UserProfile>(),
          createNaturalPersonRepository:
              context.read<CreateNaturalPersonRepository>(),
          checkPayerExistRepository: context.read<CheckPayerExistRepository>(),
          getPayerByDocumentNumberRepository:
              context.read<GetPayerByDocumentNumberRepository>(),
        ),
      ),
      Provider<ConsultEnterpriseDataRepository>(
        create: (context) => ConsultEnterpriseDataRepositoryImpl(
          AsyncHttpClient(
            type: HttpClientType.accountingService,
            authStorage: context.read<AuthStorage>(),
          ),
        ),
      ),
      Provider<CreateEnterpriseRepository>(
        create: (context) => CreateEnterpriseRepositoryImpl(
          AsyncHttpClient(
            type: HttpClientType.accountingService,
            authStorage: context.read<AuthStorage>(),
          ),
        ),
      ),
      ChangeNotifierProvider<CreatePayerViewModel>(
        create: (context) => CreatePayerViewModel(
          consultEnterpriseDataRepository:
              context.read<ConsultEnterpriseDataRepository>(),
          createEnterpriseRepository:
              context.read<CreateEnterpriseRepository>(),
          userProfile: context.read<UserProfile>(),
          checkPayerExistRepository: context.read<CheckPayerExistRepository>(),
          getPayerByDocumentNumberRepository:
              context.read<GetPayerByDocumentNumberRepository>(),
        ),
      ),
    ];
  }
}
