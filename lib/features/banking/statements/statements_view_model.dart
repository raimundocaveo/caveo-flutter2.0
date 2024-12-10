import 'package:flutter/widgets.dart';

import '../models/statements.dart';
import '../use_cases/get_statements_use_case.dart';
import 'statements_view_controller.dart';

class StatementsViewModel extends StatementsProtocol {
  bool _isLoading = false;

  @override
  bool get isLoading => _isLoading;

  List<Statement> _statements = [];

  @override
  List<Statement> get statements => _statements;

  final GetStatementsUseCase getStatementsUseCase;

  StatementsViewModel({
    required this.getStatementsUseCase,
  });

  void setLoadingState(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  Future<void> reloadData() async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 1));
    _isLoading = false;
    notifyListeners();
  }

  @override
  Future<void> loadContent() async {
    setLoadingState(true);

    getStatementsUseCase.execute(
      success: (response) {
        _statements = (response as List<dynamic>)
            .map((item) => Statement.fromMap(item as Map<String, dynamic>))
            .toList();

        debugPrint('Statements loaded: $statements');

        setLoadingState(false);
      },
      failure: (error) {
        debugPrint('Failed to load statements: $error');

        setLoadingState(false);
      },
    );
  }
}
