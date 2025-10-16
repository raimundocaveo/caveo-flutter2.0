import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../core/domain/entities/user_profile.dart';
import '../../../payer/ui/data/repository/edit_payer_repository.dart';

class EditPayerParams {
  String payerId;
  String? name;
  String? cpf;
  Address? address;

  EditPayerParams({
    required this.payerId,
    this.name,
    this.cpf,
    this.address,
  });
}

class EditNaturalPersonPayerViewModel extends ChangeNotifier {
  final EditPayerRepository _editPayerRepository;

  final UserProfile userProfile;

  late final editPayerCommand = Command1(_updatePayerCommand);

  EditNaturalPersonPayerViewModel({
    required EditPayerRepository repository,
    required this.userProfile,
  }) : _editPayerRepository = repository;

  AsyncResult<Unit> _updatePayerCommand(EditPayerParams params) async {
    final documentNumber = userProfile.enterprises.first.documentNumber;
    if (documentNumber == null) {
      return Failure(Exception('Document number is required'));
    }

    return _editPayerRepository.updatePersonalPayerEmail(
      payerId: params.payerId,
      name: params.name,
      cpf: params.cpf,
      address: params.address,
      targetEnterprise: documentNumber,
    );
  }
}
