import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../models/statament.dart';
import '../use_cases/get_statement_by_transaction_key_use_case.dart';
import 'statement_details_view_controller.dart';

class StatementDetailsViewModel extends StatementDetailsProtocol {
  bool _isLoading = false;

  @override
  bool get isLoading => _isLoading;

  BaseTransaction? _statement;

  @override
  BaseTransaction? get statement => _statement;

  final String transactionKey;
  final GetStatementByTransactionKeyUseCase getStatementByTranscationKey;

  StatementDetailsViewModel({
    required this.transactionKey, 
    required this.getStatementByTranscationKey
  });

  void setLoadingState(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  Future<void> reloadData() async {
    setLoadingState(true);
    await loadContent();
    setLoadingState(false);
  }

  @override
  Future<void> loadContent() async {
    try {
      setLoadingState(true);

      final response = await getStatementByTranscationKey.execute(transactionKey: transactionKey);

      debugPrint('Response: $response');

      _statement = response;
    } on DioException catch (e) {
      debugPrint('Error: ${e.response?.data ?? e.response ?? e.message}');
    } finally {
      setLoadingState(false);
    }
  }

  @override
  String get getTitle {
    if (_statement is PayTaxes) {
      return 'Comprovante de pagamento';
    }

    return 'Comprovante de transferência';
  }
}
