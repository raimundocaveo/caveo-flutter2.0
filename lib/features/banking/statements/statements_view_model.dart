import 'package:dio/dio.dart';

import '../../../core/domain/entities/logger_metadata.dart';
import '../../../shared/services/logger/logger_service.dart';
import '../models/statements.dart';
import '../use_cases/get_statements_use_case.dart';
import 'statements_view_controller.dart';

class StatementsViewModel extends StatementsProtocol {
  bool _isLoading = false;

  @override
  bool get isLoading => _isLoading;

  List<Statement> _statements = [];
  List<Statement> _filteredStatements = [];

  @override
  List<Statement> get statements =>
      _filterQuery.isEmpty ? _statements : _filteredStatements;

  final GetStatementsUseCase getStatementsUseCase;
  String _filterQuery = '';

  StatementsViewModel({
    required this.getStatementsUseCase,
  });

  void setLoadingState(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  Future<void> reloadData() async {
    await loadContent();
  }

  @override
  Future<void> loadContent() async {
    setLoadingState(true);

    await fetchStatements();

    setLoadingState(false);
  }

  @override
  void filterStatements(String query) {
    _filterQuery = query.toLowerCase();
    if (_filterQuery.isEmpty) {
      _filteredStatements = _statements;
    } else {
      _filteredStatements = _statements.where((statement) {
        return statement.description.toLowerCase().contains(_filterQuery) ||
            statement.type.value.toLowerCase().contains(_filterQuery) ||
            statement.transactedAt
                .toIso8601String()
                .toLowerCase()
                .contains(_filterQuery);
      }).toList();
    }

    notifyListeners();
  }

  @override
  void didTapTax(String transactionKey) {
    onTapTax?.call(transactionKey);
  }

  Future<void> fetchStatements() async {
    try {
      final taxes = await getStatementsUseCase.execute();
      _statements = taxes;
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao carregar extratos',
        error: e,
        metadata: LoggerMetadata(
          resource: 'StatementsViewModel',
          additionalData: {'action': 'fetch_statements'},
          response: {
            'error_message':
                e.response?.data?['message'] ?? 'Erro ao carregar extratos',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao carregar extratos',
        error: e,
        metadata: LoggerMetadata(
          resource: 'StatementsViewModel',
          additionalData: {'action': 'fetch_statements'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }
  }
}
