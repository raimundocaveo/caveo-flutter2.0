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
  String get descriptionField;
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
  final Function(String description)? updateDescription;

  const ClientInfoView({
    super.key,
    this.updateName,
    this.updateEmail,
    this.updatePhone,
    this.nameErrorText,
    this.emailErrorText,
    this.updateDescription,
    this.phoneNumberErrorText,
    required this.viewModel,
  });

  Widget _nameLegalPerson(String title) {
    if (!viewModel.isLegalPerson) return const SizedBox();

    return DetailsTextField(
      title: title,
      icon: Icons.person_outline,
      subtile: viewModel.fantasyName,
      isDisabled: viewModel.isEditable,
      isEditable: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Column(
      children: [
        DetailsTextField(
          onChange: updateName,
          title: l10n.nameInputTitle,
          subtile: viewModel.name,
          errorText: nameErrorText,
          icon: Icons.person_outline,
          isDisabled: viewModel.isEditable,
          isEditable: viewModel.isLegalPerson ? false : viewModel.isEditable,
        ),
        _nameLegalPerson(l10n.fantasyNameInputTitle),
        DetailsTextField(
          isEditable: false,
          title: viewModel.documentType,
          icon: Icons.person_outline,
          subtile: viewModel.documentNumber,
          isDisabled: viewModel.isEditable,
        ),
        DetailsTextField(
          isEditable: false,
          title: l10n.addressInputTitle,
          subtile: viewModel.address,
          icon: Icons.place_outlined,
          isDisabled: viewModel.isEditable,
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
        DetailsTextField(
          maxLine: 5,
          isDisabled: false,
          hasDescription: true,
          title: l10n.clientFlowDefaultObservationFieldLabel,
          isEditable: viewModel.isEditable,
          onChange: updateDescription,
          subtile: viewModel.descriptionField,
          icon: Icons.description,
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}
