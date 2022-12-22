import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class TaxesRoutesProtocol {
  void getTaxesByYear({required String year, Success? success, Failure? failure});
  void reissueTaxBillTicket({required int taxId, Success? success, Failure? failure});
  void updateTaxesStatus({required List<int> taxesIds, Success? success, Failure? failure});
  void getTaxesByMonth({required String year, required String month, Success? success, Failure? failure});
  void getTaxesById({required String id, Success? success, Failure? failure});
  void putLetsBank({required String id, Success? success, Failure? failure});
  void codeVerification({required String id, required String code, Success? success, Failure? failure});
  void getMonthClosure({required String id, Success? success, Failure? failure});
  void payAllTaxes({required String id, Success? success, Failure? failure});
}

class TaxesRoutes extends TaxesRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getTaxesByYear({required String year, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      path: '/tributos/anual?year=$year',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void reissueTaxBillTicket({required int taxId, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.post,
      path: '/tributos/segunda-via/$taxId',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void updateTaxesStatus({required List<int> taxesIds, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.put,
      data: {'taxesIds': taxesIds},
      path: '/tributos/atualizar-status',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getTaxesByMonth({required String year, required String month, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      path: '/tributos/mensal?year=$year&month=$month',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getTaxesById({required String id, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      path: '/tributos/$id',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void putLetsBank({required String id, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.put,
      path: '/tributos/pagar-letsbank/$id',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void codeVerification({required String id, required String code, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.patch,
      data: {'omieSmsCode': code},
      path: '/tributos/omie-sms-code/$id',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getMonthClosure({required String id, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      path: '/tributos/fechamento-mes/$id',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void payAllTaxes({required String id, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.post,
      data: {'enterpriseId': id},
      path: '/tributos/fechamento-mes/pagar',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
