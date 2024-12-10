import 'package:flutter/widgets.dart';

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
      _filteredStatements.isEmpty && _filterQuery.isEmpty
          ? _statements
          : _filteredStatements;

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
    setLoadingState(true);
    await Future.delayed(const Duration(seconds: 1));
    setLoadingState(false);
  }

  @override
  Future<void> loadContent() async {
    setLoadingState(true);

    getStatementsUseCase.execute(
      success: (response) {
        _statements = (response as List<dynamic>)
            .map((item) => Statement.fromMap(item as Map<String, dynamic>))
            .toList();

        _filteredStatements = _statements;

        setLoadingState(false);
      },
      failure: (error) {
        debugPrint('Failed to load statements: $error');

        setLoadingState(false);
      },
    );
  }

  @override
  void filterStatements(String query) {
    _filterQuery = query.toLowerCase();
    if (_filterQuery.isEmpty) {
      _filteredStatements = _statements;
    } else {
      _filteredStatements = _statements
          .where((statement) =>
              statement.description.toLowerCase().contains(_filterQuery) ||
              statement.recepient.toLowerCase().contains(_filterQuery) ||
              statement.confirmedAt
                  .toString()
                  .toLowerCase()
                  .contains(_filterQuery))
          .toList();
    }

    notifyListeners();
  }
}
