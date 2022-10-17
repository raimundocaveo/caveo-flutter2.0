import '../models/bank_data_model.dart';
import '../repositories/apiclient.dart';
import '../repositories/query_parameters.dart';
import 'http_entity_service.dart';

class BankDataService extends HttpEntityService<BankDataModel> {
  late QueryParameters params;

  BankDataService({required ApiClient client}) : super(client: client, resource: '/dados-bancarios');

  @override
  BankDataModel fromJson(Map<String, dynamic> json) {
    return BankDataModel.fromJson(json);
  }

  Future<List<BankDataModel>> fetchAllBanksAccounts() async {
    final request = await prepareRequest('/dados-bancarios');
    final response = await client.getSimple(request);
    final List<dynamic> rawList = response.data;
    return (rawList.map((item) => fromJson(item)).toList());
  }

  Future<BankDataModel> getFirstBankAccount() async {
    final result = await fetchAllBanksAccounts();
    return result.first;
  }

  void removeAll() {
    state = [];
    notifyListeners();
  }
}
