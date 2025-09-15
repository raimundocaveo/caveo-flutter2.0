import 'package:result_dart/result_dart.dart';

import '../../../../core/domain/value_object/money_value_object.dart';

class NetIncomeRepositoryOutputDTO {
  final MoneyValueObject value;
  final MoneyValueObject prolabore;
  final MoneyValueObject das;
  final MoneyValueObject inss;
  final MoneyValueObject irrf;
  final MoneyValueObject totalTaxes;
  final MoneyValueObject taxPercentage;
  final MoneyValueObject netIncome;

  NetIncomeRepositoryOutputDTO({
    required this.value,
    required this.prolabore,
    required this.das,
    required this.inss,
    required this.irrf,
    required this.totalTaxes,
    required this.taxPercentage,
    required this.netIncome,
  });
}

abstract class NetIncomeSimulatorRepository {
  AsyncResult<NetIncomeRepositoryOutputDTO> simulateNetIncome({
    required double total,
    required String documentNumber,
  });
}
