import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../../shared/services/v2/async_http_client.dart';
import '../../geolocation/data/repository/geolocator_repository_impl.dart';
import '../repositories/terms_repository.dart';
import '../repositories/terms_repository_impl.dart';
import '../services/terms_service.dart';
import '../services/terms_service_impl.dart';
import '../terms_viewmodel.dart';

class TermsProviders {
  List<SingleChildWidget> execute() {
    return [
      Provider<AsyncHttpClientPainelAdmin>(
        create: (context) => AsyncHttpClientPainelAdmin(),
      ),
      Provider<TermsService>(
        create: (context) => TermsServiceImpl(
          httpClient: context.read<AsyncHttpClientPainelAdmin>(),
        ),
      ),
      Provider<TermsRepository>(
        create: (context) => TermsRepositoryImpl(
          getGeolocationRepository: GeolocatorRepositoryImpl(),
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
