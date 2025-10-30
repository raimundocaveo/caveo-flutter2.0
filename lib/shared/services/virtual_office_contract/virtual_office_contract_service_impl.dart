import 'package:result_dart/result_dart.dart';
import '../../../config/config_provider.dart';
import '../../utils/launch_url.dart';
import '../v2/async_result_client.dart';
import 'virtual_office_contract_service.dart';

final class VirtualOfficeContractServiceImpl
    implements VirtualOfficeContractService {
  final AsyncResultClient client;
  VirtualOfficeContractServiceImpl({
    required this.client,
  });

  @override
  AsyncResult<Unit> getVirtualOfficeContract() async {
    await LaunchUrl.launchInBrowser(
      '${ConfigProvider.instance.baseAdminUrl}/contrato-endereco-virtual-geral',
    );

    return const Success(unit);
  }
}
