import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../../../../shared/services/address/address-service.dart';
import '../../domain/personal_payer_form_entity.dart';
import '../model/personal_payer_form_raw.dart';

class CreatePersonalPayerViewModel extends ChangeNotifier {
  PersonalPayerFormEntityRaw _formEntityRaw;
  PersonalPayerFormEntity? _formEntity;
  final AddressService addressService;

  late final updateZipCodeCommand = Command1(_updateZipCode);
  late final createPersonalPayerCommand = Command0(_createPersonalPayer);

  CreatePersonalPayerViewModel({
    required PersonalPayerFormEntityRaw formEntity,
    required this.addressService,
  }) : _formEntityRaw = formEntity;

  PersonalPayerFormEntityRaw get formEntityRaw => _formEntityRaw;
  PersonalPayerFormEntity get formEntity =>
      _formEntity ?? PersonalPayerFormEntity.empty();

  void updateAddress(PersonalPayerFormEntityRaw address) {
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

  AsyncResult<PersonalPayerFormEntity> _createPersonalPayer() async {
    try {
      final entity = PersonalPayerFormEntity.create(
        name: _formEntityRaw.name,
        taxId: _formEntityRaw.taxId,
        address: PersonalPayerAddress.create(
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
}
