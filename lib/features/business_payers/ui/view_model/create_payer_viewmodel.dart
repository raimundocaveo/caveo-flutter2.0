import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../../../invoice/domain/entities/payer.dart';
import '../../data/repository/consult_enterprise_data_impl.dart';
import '../model/consult_enterprise.dart';

class CreatePayerViewModel extends ChangeNotifier {
  final ConsultEnterpriseDataRepositoryImpl _consultEnterpriseDataRepository;
  late final consultEnterpriseCommand = Command1(_consultEnterprise);
  late final createPayerCommand = Command1(_createPayer);
  late ConsultEnterprise _enterpriseData;

  PayerEntity payerData = PayerEntity.empty();

  void setPayerEmail(String email) {
    payerData = payerData.copyWith(email: email);
    notifyListeners();
  }

  ConsultEnterprise get enterpriseData => _enterpriseData;

  CreatePayerViewModel({
    required ConsultEnterpriseDataRepositoryImpl
        consultEnterpriseDataRepository,
  }) : _consultEnterpriseDataRepository = consultEnterpriseDataRepository;

  AsyncResult<Unit> _consultEnterprise(
    String documentNumber,
  ) async {
    final response = await _consultEnterpriseDataRepository.consultEnterprise(
      documentNumber,
    );

    if (response.isError()) {
      return Failure(Exception('Erro ao consultar empresa: '));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Dados da empresa não encontrados'));
    }

    _enterpriseData = data;

    return const Success(unit);
  }

  AsyncResult<Unit> _createPayer(PayerEntity payer) async {
    await Future.delayed(const Duration(seconds: 2));

    return const Success(unit);
  }
}
