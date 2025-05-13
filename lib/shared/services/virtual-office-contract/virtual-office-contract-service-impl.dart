// ignore: file_names
import 'package:result_dart/result_dart.dart';
import '../../../.env.dart' as env;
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
    await LaunchUrl.launchInBrowser(
      '${env.BASE_ADMIN_URL_PRODUCTION}/contrato-endereco-virtual-geral',
    );

    return const Success(unit);
  }
}
