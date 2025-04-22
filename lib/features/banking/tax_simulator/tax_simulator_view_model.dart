import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TaxSimulatorViewModel extends ChangeNotifier {
  final TextEditingController incomeController = TextEditingController();
  String _rawIncome = '';
  bool get isButtonEnabled => getParsedIncome() > 0;

  TaxSimulatorViewModel() {
    incomeController.addListener(_onIncomeChanged);
  }

  void _onIncomeChanged() {
    final digitsOnly = incomeController.text.replaceAll(RegExp(r'[^0-9]'), '');

    _rawIncome = digitsOnly;

    if (digitsOnly.isEmpty) {
      incomeController.value = const TextEditingValue(
        text: 'R\$ 0,00',
        selection: TextSelection.collapsed(offset: 8),
      );
      notifyListeners();
      return;
    }

    final value = double.parse(digitsOnly) / 100;
    final formatted =
        NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$').format(value);

    incomeController.value = TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
    notifyListeners();
  }

  double getParsedIncome() {
    if (_rawIncome.isEmpty) return 0.0;
    return double.parse(_rawIncome) / 100;
  }

  @override
  void dispose() {
    incomeController.dispose();
    super.dispose();
  }
}
