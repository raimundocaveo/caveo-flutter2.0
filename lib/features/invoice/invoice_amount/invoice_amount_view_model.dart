import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import '../../../api/routes/profile_routes.dart';
import '../../../models/invoice.dart';
import '../../../shared/models/myself_model.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/extensions/string_formatter.dart';
import '../../banking/use_cases/get_user_profile_use_case.dart';
import '../../banking/use_cases/tax_simulator_without_billing_use_case.dart';
import '../../client_flow/use_cases/update_client_use_case.dart';
import 'invoice_amount_view_controller.dart';

class InvoiceAmountViewModel extends InvoiceAmountProtocol {
  double _invoiceAmount = 0.0;

  final Invoice invoice;
  final bool isEditable;
  final UpdateClientUseCaseProtocol updateClientUseCase;
  final TaxSimulatorUseCaseProtocol taxSimulatorUseCase;
  final GetUserProfileUseCaseProtocol getUserProfileUseCase;
  bool _isLoading = false;

  @override
  ValueNotifier<TaxSimulateResponse?> taxSimulationResult =
      ValueNotifier<TaxSimulateResponse?>(null);

  Myself? profile;

  @override
  ValueNotifier<bool> isNationalSimpleOptantNotifier =
      ValueNotifier<bool>(false);

  final ValueNotifier<bool> _shouldShowTaxSimulation =
      ValueNotifier<bool>(false);
  @override
  ValueNotifier<bool> get shouldShowTaxSimulation => _shouldShowTaxSimulation;
  @override
  final TextEditingController controller = TextEditingController();

  Timer? _debounce;

  InvoiceAmountViewModel({
    required this.invoice,
    required this.isEditable,
    required this.updateClientUseCase,
    required this.taxSimulatorUseCase,
    required this.getUserProfileUseCase,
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

  Future<String?> getDocumentNumber() async {
    try {
      final userInfo =
          await GetUserProfileUseCase(routes: ProfileRoutes()).execute();
      return userInfo.enterprises?.first.documentNumber;
    } on DioException catch (e, stackTrace) {
      await Sentry.captureException(e, stackTrace: stackTrace);
      return null;
    }
  }

  Future<void> simulateTaxes() async {
    debugPrint('Simulating taxes with amount: $_invoiceAmount');
    if (invoiceAmount.moneyToDouble() <= 1.0) {
      _shouldShowTaxSimulation.value = false;
      notifyListeners();
      return;
    }

    _isLoading = true;

    try {
      final documentNumber = await getDocumentNumber();
      if (documentNumber == null) {
        _shouldShowTaxSimulation.value = false;
        notifyListeners();
        return;
      }
      final result = await taxSimulatorUseCase.execute(
        value: _invoiceAmount,
        documentNumber: documentNumber,
      );
      taxSimulationResult.value = result;
      _shouldShowTaxSimulation.value = true;
      notifyListeners();
    } on Exception catch (_) {
      _shouldShowTaxSimulation.value = false;
      notifyListeners();
    } finally {
      _isLoading = false;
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
  bool get isButtonDisabled => !_shouldShowTaxSimulation.value;
  @override
  bool get isLoading => _isLoading;

  @override
  Future<Myself> getUserProfile() async {
    final response = await getUserProfileUseCase.execute();

    isNationalSimpleOptantNotifier.value =
        response.enterprises?.first.isNationalSimpleOptant ?? true;

    notifyListeners();

    return response;
  }
}
