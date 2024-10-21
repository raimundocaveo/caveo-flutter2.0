import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../support/extensions/double_formatter.dart';
import '../components/overdue_tax_item/overdue_tax_item_view.dart';
import '../components/overdue_tax_item/overdue_tax_item_view_model.dart';
import '../models/overdue_taxes.dart';
import '../use_cases/get_overdue_statements_use_case.dart';
import 'overdue_taxes_view_controller.dart';

class OverdueTaxesViewModel extends OverdueTaxesProcol {
  bool _isLoading = false;

  String _totalOverdueTaxes = 'R\$ 0,00';

  List<OverdueTaxes> _taxes = [];

  final Localization l10n;
  final GetOverdueTaxesUseCase getOverdueTaxesUseCase;

  OverdueTaxesViewModel({
    required this.l10n,
    required this.getOverdueTaxesUseCase,
  });

  @override
  bool get isLoading => _isLoading;

  @override
  String get totalOverdueTaxes => _totalOverdueTaxes;

  @override
  List<OverdueTaxItemViewModelProtocol> get taxes {
    return _taxes.map((tax) {
      return OverdueTaxItemViewModel(tax: tax);
    }).toList();
  }

  @override
  Future<void> onRefresh() async {
    getDueTaxes();
  }

  void setLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  void getDueTaxes() {
    setLoading(true);

    getOverdueTaxesUseCase.execute(
      success: (response) {
        final overdueTaxes = (response['data'] as List<OverdueTaxes>);

        _taxes = overdueTaxes;

        final total = response['total'] as num;
        _totalOverdueTaxes = total.toDouble().toMoney();

        setLoading(false);
      },
      failure: (error) {
        debugPrint('Error: $error');
        setLoading(false);
      },
    );
  }

  @override
  void didTapTax(String id) {
    onTapTax?.call(id);
  }
}
