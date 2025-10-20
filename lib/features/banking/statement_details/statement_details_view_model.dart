import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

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

      _statement = response;
    } on DioException catch (e, stackTrace) {
      debugPrintStack(stackTrace: stackTrace);
      await Sentry.captureException(e, stackTrace: stackTrace); 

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
