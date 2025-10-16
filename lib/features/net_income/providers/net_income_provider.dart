import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../core/domain/entities/user_profile.dart';
import '../../../shared/services/v2/async_http_client.dart';
import '../../auth/services/auth_storage.dart';
import '../data/repository/net_income_simulator.dart';
import '../data/repository/net_income_simulator_impl.dart';
import '../ui/net_income_viewmodel.dart';

class NetIncomeProvider {
  List<SingleChildWidget> execute() {
    return [
      Provider<NetIncomeSimulatorRepository>(
        create: (context) => NetIncomeSimulatorRepositoryImpl(
          AsyncHttpClient(
            type: HttpClientType.accountingService,
            authStorage: context.read<AuthStorage>(),
          ),
        ),
      ),
      ChangeNotifierProvider<NetIncomeViewModel>(
        create: (context) => NetIncomeViewModel(
          repository: context.read<NetIncomeSimulatorRepository>(),
          userProfile: context.read<UserProfile>(),
        ),
      )
    ];
  }
}
