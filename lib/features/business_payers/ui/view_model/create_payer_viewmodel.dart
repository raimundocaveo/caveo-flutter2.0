import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../../data/repository/consult_enterprise_data_impl.dart';
import '../model/consult_enterprise.dart';

class CreatePayerViewModel extends ChangeNotifier {
  final ConsultEnterpriseDataRepositoryImpl _consultEnterpriseDataRepository;

  late final consultEnterpriseCommand = Command1(_consultEnterprise);

  late ConsultEnterprise _enterpriseData;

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
}
