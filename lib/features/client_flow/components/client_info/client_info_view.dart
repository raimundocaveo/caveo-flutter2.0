import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../../../../support/components/details_text_field.dart';
import '../../../../support/utils/constants.dart';

abstract class ClientInfoViewModelProtocol extends ChangeNotifier {
  String get name;
  String get email;
  String get address;
  String get phoneType;
  String get emailType;
  String get phoneNumber;
  String get fantasyName;
  bool get isLegalPerson;
  bool get isEditable;
  String get documentType;
  String? get documentNumber;
}

class ClientInfoView<ViewModel extends ClientInfoViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  final String? emailErrorText;
  final String? nameErrorText;
  final String? phoneNumberErrorText;
  final Function(String name)? updateName;
  final Function(String email)? updateEmail;
  final Function(String phone)? updatePhone;

  const ClientInfoView({
    super.key,
    this.updateName,
    this.updateEmail,
    this.updatePhone,
    this.nameErrorText,
    this.emailErrorText,
    required this.viewModel,
    this.phoneNumberErrorText,
  });

  Widget get _nameLegalPerson {
    if (!viewModel.isLegalPerson) return const SizedBox();

    return DetailsTextField(
      title: 'Nome fantasia',
      isEditable: viewModel.isLegalPerson ? false : viewModel.isEditable,
      isDisabled: viewModel.isEditable,
      subtile: viewModel.fantasyName,
      icon: Icons.person_outline,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DetailsTextField(
          title: 'Nome',
          isEditable: viewModel.isLegalPerson ? false : viewModel.isEditable,
          isDisabled: viewModel.isEditable,
          subtile: viewModel.name,
          errorText: nameErrorText,
          onChange: updateName,
          icon: Icons.person_outline,
        ),
        _nameLegalPerson,
        DetailsTextField(
          title: viewModel.documentType,
          isEditable: false,
          isDisabled: viewModel.isEditable ? true : false,
          subtile: viewModel.documentNumber,
          icon: Icons.person_outline,
        ),
        DetailsTextField(
          title: 'Endereço',
          isEditable: false,
          isDisabled: viewModel.isEditable ? true : false,
          subtile: viewModel.address,
          icon: Icons.place_outlined,
        ),
        DetailsTextField(
          title: viewModel.emailType,
          isEditable: viewModel.isEditable,
          errorText: emailErrorText,
          isDisabled: false,
          subtile: viewModel.email,
          onChange: updateEmail,
          icon: Icons.email_outlined,
        ),
        DetailsTextField(
          title: viewModel.phoneType,
          errorText: phoneNumberErrorText,
          onChange: updatePhone,
          isEditable: viewModel.isEditable,
          isDisabled: false,
          subtile: viewModel.phoneNumber,
          icon: Icons.phone_outlined,
          inputFormatters: [
            MaskTextInputFormatter(
              mask: Constants.phoneNumberMask,
              filter: {'0': RegExp(r'[0-9]')},
            )
          ],
        ),
      ],
    );
  }
}
