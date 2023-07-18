import '../models/bank_model.dart';
import '../repositories/apiclient.dart';
import '../repositories/query_parameters.dart';
import 'http_entity_service.dart';

class BankService extends HttpEntityService<BankModel> {
  late QueryParameters params;

  BankService({required ApiClient client}) : super(client: client, resource: '/ferramentas/agencias-bancarias');

  @override
  BankModel fromJson(Map<String, dynamic> json) {
    return BankModel.fromJson(json);
  }

  Future<List<BankModel>> fetchAllBanks() async {
    final request = await prepareRequest('/ferramentas/agencias-bancarias');
    final response = await client.getSimple(request);
    final List rawList = response.data;

    return rawList.map((item) => fromJson(item)).toList();
  }

  Future<List<BankModel>> searchBankName(String bankName) async {
    return await fetchAllBanks().then((value) {
      return value.where((element) {
        return element.name!.toLowerCase().contains(bankName.toLowerCase());
      }).toList();
    });
  }
}
