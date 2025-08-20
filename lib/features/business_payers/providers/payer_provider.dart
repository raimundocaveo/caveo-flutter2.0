import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../shared/services/v2/async_http_client.dart';
import '../data/repository/consult_enterprise_data_impl.dart';
import '../ui/view_model/create_payer_viewmodel.dart';

class PayerProvider {
  List<SingleChildWidget> execute() {
    return [
      Provider<ConsultEnterpriseDataRepositoryImpl>(
        create: (context) => ConsultEnterpriseDataRepositoryImpl(
          AsyncHttpClient(
            type: HttpClientType.accountingService,
          ),
        ),
      ),
      ChangeNotifierProvider<CreatePayerViewModel>(
        create: (context) => CreatePayerViewModel(
          consultEnterpriseDataRepository:
              context.read<ConsultEnterpriseDataRepositoryImpl>(),
        ),
      ),
    ];
  }
}
