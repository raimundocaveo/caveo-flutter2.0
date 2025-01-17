import 'package:flutter/widgets.dart';

import '../models/statements.dart';
import '../use_cases/get_statement_by_id_use_case.dart';
import 'statement_details_view_controller.dart';

class StatementDetailsViewModel extends StatementDetailsProtocol {
  bool _isLoading = false;

  @override
  bool get isLoading => _isLoading;

  late final String _statementId;
  Statement? _statement;

  @override
  Statement? get statement => _statement;

  final GetStatementByIdUseCase getStatementByIdUseCase;

  StatementDetailsViewModel(this._statementId, this.getStatementByIdUseCase);

  void setLoadingState(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  Future<void> reloadData() async {
    setLoadingState(true);
    await Future.delayed(const Duration(seconds: 1));
    await loadContent();
    setLoadingState(false);
  }

  @override
  Future<void> loadContent() async {
    setLoadingState(true);

    getStatementByIdUseCase.execute(
      statementId: _statementId,
      success: (response) {
        _statement = Statement.fromMap(response);
      },
      failure: (error) {
        debugPrint('Failed to load statement: $error');
      },
      onComplete: () {
        setLoadingState(false);
      },
    );
  }

  @override
  String get getTitle {
    if (statement?.type == StatementType.bankSlipCovenantPayment) {
      return 'Comprovante de pagamento';
    }

    return 'Comprovante de transferência';
  }
}
