import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../../../../core/domain/entities/user_profile.dart';
import '../../../../shared/services/address/address-service.dart';
import '../../../invoice/model/invoice_api_model.dart';
import '../../../payer/ui/data/get_payer_by_document_number_repository.dart';
import '../../../payer/ui/data/models/payer_api_model.dart';
import '../../../payer/ui/data/repository/check_payer_exist_repository.dart';
import '../../data/repository/create_natural_person_payer_repository.dart';
import '../../domain/natural_person_payer_form_entity.dart';
import '../model/natural_person_payer_form_raw.dart';

class CreateNaturalPersonPayerViewModel extends ChangeNotifier {
  NaturalPersonPayerFormEntityRaw _formEntityRaw;
  NaturalPersonPayerFormEntity? _formEntity;
  final AddressService addressService;
  final UserProfile userProfile;
  CreateNaturalPersonRepository createNaturalPersonRepository;
  GetPayerByDocumentNumberRepository getPayerByDocumentNumberRepository;
  CheckPayerExistRepository checkPayerExistRepository;
  late final canCreatePayerCommand = Command1(_checkPayerExist);

  late final updateZipCodeCommand = Command1(_updateZipCode);
  late final confirmDataCommand = Command0(_confirmDataPersonalPayer);
  late final createPayerCommand = Command0(_createPayer);
  late final getPayerByDocumentNumberCommand = Command1(
    _getPayerByDocumentNumber,
  );

  CreateNaturalPersonPayerViewModel({
    required NaturalPersonPayerFormEntityRaw formEntity,
    required this.addressService,
    required this.userProfile,
    required this.createNaturalPersonRepository,
    required this.checkPayerExistRepository,
    required this.getPayerByDocumentNumberRepository,
  }) : _formEntityRaw = formEntity;

  NaturalPersonPayerFormEntityRaw get formEntityRaw => _formEntityRaw;
  NaturalPersonPayerFormEntity get formEntity =>
      _formEntity ?? NaturalPersonPayerFormEntity.empty();

  void updateAddress(NaturalPersonPayerFormEntityRaw address) {
    _formEntityRaw = _formEntityRaw.copyWith(
      address: address.address,
    );
    notifyListeners();
  }

  void updatePersonalData({
    required String name,
    required String taxId,
  }) {
    _formEntityRaw = _formEntityRaw.copyWith(
      name: name,
      taxId: taxId,
    );
    notifyListeners();
  }

  AsyncResult<AddressServiceResponse> _updateZipCode(String zipCode) async {
    final response =
        await addressService.getAddress(zipCode.replaceAll(RegExp(r'\D'), ''));

    if (response.isError()) {
      return Failure(Exception('Erro ao buscar informações do endereço'));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao buscar informações do endereço'));
    }

    return Success(data);
  }

  AsyncResult<NaturalPersonPayerFormEntity> _confirmDataPersonalPayer() async {
    try {
      final entity = NaturalPersonPayerFormEntity.create(
        name: _formEntityRaw.name,
        taxId: _formEntityRaw.taxId,
        address: NaturalPersonPayerAddress.create(
          street: _formEntityRaw.address.street,
          city: _formEntityRaw.address.city,
          state: _formEntityRaw.address.state,
          zipCode: _formEntityRaw.address.zipCode,
          neighborhood: _formEntityRaw.address.neighborhood,
          number: _formEntityRaw.address.number,
          complement: _formEntityRaw.address.complement,
        ),
      );
      _formEntity = entity;
      notifyListeners();

      return Success(entity);
    } on ArgumentError catch (e) {
      return Failure(e.message);
    } on Object {
      return Failure(Exception('Erro ao confirmar os dados'));
    }
  }

  AsyncResult<Unit> _createPayer() async {
    final documentNumber = userProfile.enterprises.first.documentNumber;

    if (documentNumber == null) {
      return Failure(Exception('Número do documento da empresa é vazio'));
    }

    final person = _formEntity;

    if (person == null) {
      return Failure(Exception('Dados do pagador não confirmados'));
    }

    final addressNumber = person.address.number;

    if (addressNumber == null) {
      return Failure(Exception('Número do endereço é obrigatório'));
    }

    final response = await createNaturalPersonRepository.createPayer(
      CreateNaturalPersonInput(
        cep: person.address.zipCode,
        city: person.address.city,
        cpf: person.taxId.unformattedValue,
        cnpj: documentNumber,
        name: person.name,
        neighborhood: person.address.neighborhood,
        number: addressNumber,
        street: person.address.street,
        uf: person.address.state,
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

    final response = await checkPayerExistRepository.canCreatePayer(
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

    final payer = response.getOrNull();

    if (payer == null) {
      return Failure(Exception('Pagador não encontrado'));
    }

    return Success(payer);
  }
}
