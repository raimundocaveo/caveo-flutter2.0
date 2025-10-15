// ignore: file_names
import 'package:result_dart/result_dart.dart';
import '../../../config/config_provider.dart';
import '../../utils/launch_url.dart';
import '../v2/async_result_client.dart';
import 'virtual-office-contract-service.dart';

final class VirtualOfficeContractServiceImpl
    implements VirtualOfficeContractService {
  final AsyncResultClient client;
  VirtualOfficeContractServiceImpl({
    required this.client,
  });

  @override
  AsyncResult<Unit> getVirtualOfficeContract() async {
    final adminUrl = ConfigProvider.instance.baseAdminUrl.toString();
    await LaunchUrl.launchInBrowser(
      '$adminUrl/contrato-endereco-virtual-geral',
    );

    return const Success(unit);
  }
}
