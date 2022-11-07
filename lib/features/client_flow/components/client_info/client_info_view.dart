import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../../../../support/components/details_text_field.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/localize.dart';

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

  Widget _nameLegalPerson(String title) {
    if (!viewModel.isLegalPerson) return const SizedBox();

    return DetailsTextField(
      title: title,
      icon: Icons.person_outline,
      subtile: viewModel.fantasyName,
      isDisabled: viewModel.isEditable,
      isEditable: viewModel.isLegalPerson ? false : viewModel.isEditable,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Column(
      children: [
        DetailsTextField(
          onChange: updateName,
          title: l10n.nameLabel,
          subtile: viewModel.name,
          errorText: nameErrorText,
          icon: Icons.person_outline,
          isDisabled: viewModel.isEditable,
          isEditable: viewModel.isLegalPerson ? false : viewModel.isEditable,
        ),
        _nameLegalPerson(l10n.fantasyNameLabel),
        DetailsTextField(
          isEditable: false,
          title: viewModel.documentType,
          icon: Icons.person_outline,
          subtile: viewModel.documentNumber,
          isDisabled: viewModel.isEditable ? true : false,
        ),
        DetailsTextField(
          isEditable: false,
          title: l10n.addressLabel,
          subtile: viewModel.address,
          icon: Icons.place_outlined,
          isDisabled: viewModel.isEditable ? true : false,
        ),
        DetailsTextField(
          isDisabled: false,
          onChange: updateEmail,
          subtile: viewModel.email,
          errorText: emailErrorText,
          title: viewModel.emailType,
          icon: Icons.email_outlined,
          isEditable: viewModel.isEditable,
        ),
        DetailsTextField(
          isDisabled: false,
          onChange: updatePhone,
          title: viewModel.phoneType,
          errorText: phoneNumberErrorText,
          isEditable: viewModel.isEditable,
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
