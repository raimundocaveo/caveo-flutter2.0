import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../../shared/services/v2/async_http_client.dart';
import '../../auth/services/auth_storage.dart';
import '../../geolocation/data/services/geolocator_service_impl.dart';
import '../repositories/terms_repository.dart';
import '../repositories/terms_repository_impl.dart';
import '../services/terms_service.dart';
import '../services/terms_service_impl.dart';
import '../terms_viewmodel.dart';

class TermsProviders {
  List<SingleChildWidget> execute() {
    return [
      Provider<AsyncHttpClientPainelAdmin>(
        create: (context) => AsyncHttpClientPainelAdmin(
          authStorage: context.read<AuthStorage>(),
        ),
      ),
      Provider<TermsService>(
        create: (context) => TermsServiceImpl(
          httpClient: context.read<AsyncHttpClientPainelAdmin>(),
        ),
      ),
      Provider<TermsRepository>(
        create: (context) => TermsRepositoryImpl(
          getGeolocationRepository: GeolocatorServiceImpl(
            httpClient: context.read<AsyncHttpClientPainelAdmin>(),
          ),
          termsService: context.read<TermsService>(),
        ),
      ),
      ChangeNotifierProvider<TermsViewModel>(
        create: (context) => TermsViewModel(
          termsRepository: context.read<TermsRepository>(),
        ),
      ),
    ];
  }
}
