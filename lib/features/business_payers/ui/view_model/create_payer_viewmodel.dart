import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../../../../core/domain/entities/user_profile.dart';

import '../../../payer/ui/data/models/payer_api_model.dart';
import '../../../payer/ui/data/repository/check_payer_exist_repository.dart';
import '../../../payer/ui/data/repository/get_payer_by_document_number_repository.dart';
import '../../data/repository/consult_enterprise_data_repository.dart';
import '../../data/repository/create_enterprise_repository.dart';
import '../model/consult_enterprise.dart';

class CreatePayerViewModel extends ChangeNotifier {
  final ConsultEnterpriseDataRepository _consultEnterpriseDataRepository;
  final CreateEnterpriseRepository _createEnterpriseRepository;
  final CheckPayerExistRepository _checkPayerExistRepository;
  final GetPayerByDocumentNumberRepository getPayerByDocumentNumberRepository;
  final UserProfile userProfile;
  late final consultEnterpriseCommand = Command1(_consultEnterprise);
  late final createPayerCommand = Command0(_createPayer);
  late final canCreatePayerCommand = Command1(_checkPayerExist);
  late final getPayerByDocumentNumberCommand =
      Command1(_getPayerByDocumentNumber);

  late ConsultEnterprise _enterpriseData;

  String _email = '';

  String get email => _email;

  void setPayerEmail(String email) {
    _email = email;
    notifyListeners();
  }

  ConsultEnterprise get enterpriseData => _enterpriseData;

  CreatePayerViewModel({
    required ConsultEnterpriseDataRepository consultEnterpriseDataRepository,
    required CreateEnterpriseRepository createEnterpriseRepository,
    required this.userProfile,
    required CheckPayerExistRepository checkPayerExistRepository,
    required this.getPayerByDocumentNumberRepository,
  })  : _consultEnterpriseDataRepository = consultEnterpriseDataRepository,
        _createEnterpriseRepository = createEnterpriseRepository,
        _checkPayerExistRepository = checkPayerExistRepository;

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

  AsyncResult<Unit> _createPayer() async {
    final documentNumber = userProfile.enterprises.first.documentNumber;

    if (documentNumber == null) {
      return Failure(Exception('Número do documento da empresa é vazio'));
    }

    final response = await _createEnterpriseRepository.createPayer(
      CreateEnterpriseInput(
        cep: _enterpriseData.address.zipCode,
        cityCode: _enterpriseData.address.city,
        email: _email,
        targetCNPJ: _enterpriseData.documentNumber.unformattedValue,
        cnpj: documentNumber,
        municipalRegistration: '_enterpriseData.address.municipalRegistration',
        name: _enterpriseData.name,
        neighborhood: _enterpriseData.address.neighborhood,
        number: 0,
        street: _enterpriseData.address.street,
        uf: _enterpriseData.address.state,
      ),
    );

    if (response.isError()) {
      return Failure(Exception('Erro ao criar pagador'));
    }

    return const Success(unit);
  }

  AsyncResult<Unit> _checkPayerExist(String payerDocumentNumber) async {
    final documentNumber = userProfile.enterprises.first.documentNumber;

    if (documentNumber == null) {
      return Failure(Exception('Número do documento da empresa é vazio'));
    }

    final response = await _checkPayerExistRepository.canCreatePayer(
      CheckPayerExistInputRepository(
        documentNumber: documentNumber,
        payerDocumentNumber: payerDocumentNumber,
      ),
    );

    if (response.isError()) {
      return Failure(Exception('Erro ao verificar se pagador existe'));
    }

    return const Success(unit);
  }

  AsyncResult<PayerAPIModel> _getPayerByDocumentNumber(
    String payerDocumentNumber,
  ) async {
    final documentNumber = userProfile.enterprises.first.documentNumber;

    if (documentNumber == null) {
      return Failure(Exception('Número do documento da empresa é vazio'));
    }

    final response = await getPayerByDocumentNumberRepository.execute(
      documentNumber,
      payerDocumentNumber,
    );

    if (response.isError()) {
      return Failure(Exception('Erro ao buscar pagador'));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Pagador não encontrado'));
    }

    return Success(data);
  }
}
