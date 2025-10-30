import 'package:dio/dio.dart';

import '../../../core/domain/entities/logger_metadata.dart';
import '../../../shared/services/logger/logger_service.dart';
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
    required this.getStatementByTranscationKey,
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

      final response = await getStatementByTranscationKey.execute(
          transactionKey: transactionKey);

      _statement = response;
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao carregar detalhes do comprovante',
        error: e,
        metadata: LoggerMetadata(
          resource: 'StatementDetailsViewModel',
          additionalData: {'action': 'load_content'},
          response: {
            'error_message': e.response?.data?['message'] ??
                'Erro ao carregar detalhes do comprovante',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao carregar detalhes do comprovante',
        error: e,
        metadata: LoggerMetadata(
          resource: 'StatementDetailsViewModel',
          additionalData: {'action': 'load_content'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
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
