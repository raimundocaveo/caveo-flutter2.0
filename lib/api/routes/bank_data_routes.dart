import 'package:flutter/material.dart';

import '../../models/bank_data.dart';
import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class BankDataRoutesProtocol {
  void getBankData({Success? success, Failure? failure});
  void getDataBank({
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
  });
  void getAllBanks({Success? success, Failure? failure});
  void updateBankData({required BankData bankData, required int id, Success? success, Failure? failure});
  void saveBankData({required BankData bankData, Success? success, Failure? failure});
}

class BankDataRoutes extends BankDataRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getBankData({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v2',
      path: '/dados-bancarios/omie-cash',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getDataBank({
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
  }) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v2',
      path: '/dados-bancarios/',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure, onComplete: onComplete);
  }

  @override
  void updateBankData({required BankData bankData, required int id, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.put,
      version: 'v2',
      path: '/dados-bancarios/$id',
      data: bankData.toMap(),
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void saveBankData({required BankData bankData, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.post,
      version: 'v2',
      path: '/dados-bancarios',
      data: bankData.toMap(),
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getAllBanks({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v2',
      path: '/ferramentas/agencias-bancarias',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
