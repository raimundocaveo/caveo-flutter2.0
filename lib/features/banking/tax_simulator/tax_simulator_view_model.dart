import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
// ...existing code...
import '../../../api/routes/profile_routes.dart';
import '../../../api/routes/taxes_routes.dart';
import '../use_cases/get_user_profile_use_case.dart';
import '../use_cases/tax_simulator_use_case.dart';

class TaxSimulatorViewModel extends ChangeNotifier {
  final TextEditingController incomeController = TextEditingController();
  final TaxSimulatorWithoutBillingUseCase _useCase;
  final GetUserProfileUseCase _getUserProfileUseCase;
  late final Command0 getUserProfileCommand = Command0(getUserProfile);

  TaxSimulatorViewModel()
      : _useCase = TaxSimulatorWithoutBillingUseCase(
          routes: TaxesRoutes(),
        ),
        _getUserProfileUseCase = GetUserProfileUseCase(
          routes: ProfileRoutes(),
        ) {
    incomeController.addListener(_onIncomeChanged);
  }

  String _rawIncome = '';
  bool _isLoading = false;
  String? _error;
  TaxSimulateWithoutResponse? _response;
  bool _shouldShowResult = false;
  bool get isIncomeTooLow => getParsedIncome() < 177.64;
  bool get isButtonEnabled => getParsedIncome() >= 177.64;
  bool get hasUserStartedTyping => _rawIncome.isNotEmpty;
  bool get isLoading => _isLoading;
  String? get error => _error;
  TaxSimulateWithoutResponse? get result => _response;
  bool isNationalSimpleOptant = true;

  bool get shouldShowResult => _shouldShowResult;
  set shouldShowResult(bool value) {
    _shouldShowResult = value;
    notifyListeners();
  }

  Future<String?> getDocumentNumber() async {
    try {
      final userInfo =
          await GetUserProfileUseCase(routes: ProfileRoutes()).execute();
      return userInfo.enterprises?.first.documentNumber;
    } on DioException catch (e, stackTrace) {
      debugPrintStack(stackTrace: stackTrace);
      await Sentry.captureException(e, stackTrace: stackTrace); 
      return null;
    }
  }

  AsyncResult<Unit> getUserProfile() async {
    try {
      final userProfile = await _getUserProfileUseCase.execute();

      isNationalSimpleOptant =
          userProfile.enterprises?.first.isNationalSimpleOptant ?? true;

      return const Success(unit);
    } on Exception catch (e, stackTrace) {
      _error = e.toString();
      debugPrintStack(stackTrace: stackTrace);
      await Sentry.captureException(e, stackTrace: stackTrace); 
      return Failure(Exception('Erro ao obter perfil do usuário'));
    } finally {
      notifyListeners();
    }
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

  Future<void> simulateTax() async {
    if (getParsedIncome() < 177.64) {
      _error = 'O valor mínimo para simulação é R\$ 177,64';
      notifyListeners();
      return;
    }

    _isLoading = true;
    _error = null;
    _response = null;
    notifyListeners();

    try {
      final value = getParsedIncome();
      final documentNumber = await getDocumentNumber();
      if (documentNumber == null) {
        return;
      }
      final result =
          await _useCase.execute(value: value, documentNumber: documentNumber);
      _response = result;
      shouldShowResult = true;
    } on Exception catch (e, stackTrace) {
      _error = e.toString();
      await Sentry.captureException(e, stackTrace: stackTrace);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    incomeController.dispose();
    super.dispose();
  }

  String formatCurrency(double value) {
    final valueStr = value.toStringAsFixed(2);
    final parts = valueStr.split('.');
    final integerPart = parts[0];
    final decimalPart = parts[1];

    final reg = RegExp(r'\B(?=(\d{3})+(?!\d))');
    final formattedInt = integerPart.replaceAllMapped(reg, (match) => '.');

    return 'R\$ $formattedInt,$decimalPart';
  }
}
