import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../core/domain/entities/user_profile.dart';
import '../../../payer/ui/data/repository/edit_payer_repository.dart';

class BusinessPayerEditEmailViewModel extends ChangeNotifier {
  final EditPayerRepository repository;
  final UserProfile userProfile;
  late final updatePayerCommand = Command2(_upsertPayer);

  BusinessPayerEditEmailViewModel({
    required this.repository,
    required this.userProfile,
  });

  AsyncResult<Unit> _upsertPayer(String payerId, String email) async {
    final documentNumber = userProfile.enterprises.first.documentNumber;
    if (documentNumber == null) {
      return Failure(Exception('CNPJ inválido'));
    }
    final result = await repository.updateBusinessPayer(
      targetEnterprise: documentNumber,
      payerId: payerId,
      email: email,
    );

    return result;
  }
}
