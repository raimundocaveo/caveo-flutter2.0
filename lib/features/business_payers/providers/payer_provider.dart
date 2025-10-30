import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../core/domain/entities/user_profile.dart';
import '../../../shared/services/address/address_service.dart';
import '../../../shared/services/v2/async_http_client.dart';
import '../../auth/services/auth_storage.dart';
import '../../natural_person_payers/data/repository/create_natural_person_payer_repository.dart';
import '../../natural_person_payers/data/repository/create_natural_person_payer_repository_impl.dart';
import '../../natural_person_payers/ui/model/natural_person_payer_form_raw.dart';
import '../../natural_person_payers/ui/view_model/create_natural_person_payer_viewmodel.dart';
import '../../payer/ui/data/get_payer_by_document_number_repository.dart';
import '../../payer/ui/data/get_payer_by_document_number_repository_impl.dart';
import '../../payer/ui/data/repository/check_payer_exist_repository.dart';
import '../../payer/ui/data/repository/check_payer_exist_repository_impl.dart';
import '../data/repository/consult_enterprise_data_impl.dart';
import '../data/repository/consult_enterprise_data_repository.dart';
import '../data/repository/create_enterprise_repository.dart';
import '../data/repository/create_enterprise_repository_impl.dart';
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
