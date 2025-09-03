import 'package:flutter/foundation.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../../core/domain/entities/user_profile.dart';
import '../data/repository/net_income_simulator.dart';

class NetIncomeViewModel extends ChangeNotifier {
  final NetIncomeSimulatorRepository _repository;
  final UserProfile _userProfile;
  late final simulateCommand = Command1(_simulateNetIncome);
  NetIncomeRepositoryOutputDTO? _result;

  NetIncomeRepositoryOutputDTO? get result => _result;

  NetIncomeViewModel({
    required NetIncomeSimulatorRepository repository,
    required UserProfile userProfile,
  })  : _repository = repository,
        _userProfile = userProfile;

  AsyncResult<Unit> _simulateNetIncome(
    double total,
  ) async {
    final documentNumber = _userProfile.enterprises.first.documentNumber;
    if (documentNumber == null) {
      return Failure(
        Exception('Document number is required for net income simulation'),
      );
    }

    final response = await _repository.simulateNetIncome(
      total: total,
      documentNumber: documentNumber,
    );

    if (response.isError()) {
      return Failure(
        Exception('Failed to simulate net income'),
      );
    }

    _result = response.getOrNull();

    return const Success(unit);
  }

  bool isNationalSimpleOptant() {
    return _userProfile.enterprises.first.isNationalSimpleOptant;
  }
}
