import 'dart:async';
import 'package:flutter/material.dart';

import '../../../models/invoice.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/extensions/string_formatter.dart';
import '../../banking/use_cases/tax_simulator_use_case.dart';
import '../../client_flow/use_cases/update_client_use_case.dart';
import 'invoice_amount_view_controller.dart';

class InvoiceAmountViewModel extends InvoiceAmountProtocol {
  double _invoiceAmount = 0.0;

  final Invoice invoice;
  final bool isEditable;
  final UpdateClientUseCaseProtocol updateClientUseCase;
  final TaxSimulatorUseCaseProtocol taxSimulatorUseCase;
  @override
  TaxSimulateResponse? taxSimulationResult;
  bool _shouldShowTaxSimulation = false;
  @override
  bool get shouldShowTaxSimulation => _shouldShowTaxSimulation;
  @override
  final TextEditingController controller = TextEditingController();
  Timer? _debounce;

  InvoiceAmountViewModel({
    required this.invoice,
    required this.isEditable,
    required this.updateClientUseCase,
    required this.taxSimulatorUseCase,
  }) {
    controller.text = invoice.amount?.toMoney() ?? '';

    controller.addListener(() {
      final text = controller.text;
      _invoiceAmount = text.isEmpty ? 0.0 : text.moneyToDouble();

      _debounce?.cancel();
      _debounce = Timer(const Duration(milliseconds: 200), () {
        simulateTaxes();
      });

      notifyListeners();
    });
  }

  Future<void> simulateTaxes() async {
    if (_invoiceAmount == 0) {
      _shouldShowTaxSimulation = false;
      notifyListeners();
      return;
    }

    try {
      final result = await taxSimulatorUseCase.execute(value: _invoiceAmount);
      taxSimulationResult = result;
      _shouldShowTaxSimulation = true;
      notifyListeners();
    } catch (e) {
      _shouldShowTaxSimulation = false;
      notifyListeners();
    }
  }

  @override
  String get clientName => invoice.client?.name ?? '';

  @override
  String get invoiceAmount => _invoiceAmount.toMoney();

  @override
  void didTapNextStep() {
    invoice.amount = _invoiceAmount;

    updateNSFE(_invoiceAmount);

    if (isEditable) {
      onPopWithResult?.call(invoice);
    } else {
      onTapNextStep?.call(invoice);
    }
  }

  @override
  void updateNSFE(double? amount) {
    invoice.amount = amount;

    updateClientUseCase.executeUpdateInvoice(
      invoice: invoice,
      success: (response) => {
        print('Success'),
      },
      failure: (error) => {
        print('Error'),
      },
    );
  }

  @override
  void updateInvoiceAmount(String amount) {
    _invoiceAmount = amount.moneyToDouble();
    notifyListeners();
  }

  @override
  void calculateAmount() {
    final listOfServices = invoice.services ?? [];
    if (listOfServices.isEmpty) return;

    for (var service in listOfServices) {
      _invoiceAmount += service.valorServico ?? 0.0;
    }
    controller.text = _invoiceAmount.toMoney();
    simulateTaxes();
    notifyListeners();
  }

  @override
  bool get isButtonDisabled => !_shouldShowTaxSimulation;
}
