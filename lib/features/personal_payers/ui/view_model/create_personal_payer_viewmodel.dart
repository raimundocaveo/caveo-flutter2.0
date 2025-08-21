import 'package:flutter/material.dart';
import '../../domain/personal_payer_form_entity.dart';

class CreatePersonalPayerViewModel extends ChangeNotifier {
  PersonalPayerFormEntity _formEntity;

  CreatePersonalPayerViewModel({
    required PersonalPayerFormEntity formEntity,
  }) : _formEntity = formEntity;

  PersonalPayerFormEntity get formEntity => _formEntity;
}
