import 'package:flutter/material.dart';

import '../../../../shared/components/detail_row.dart';
import '../../../../support/components/default_text_area.dart';
import '../../../../support/extensions/widget_extension.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/localize.dart';
import '../../../profile/components/text_field_visible.dart';
import '../../../../shared/utils/phone_number_mask.dart';

abstract class ClientInfoViewModelProtocol extends ChangeNotifier {
  String get showName;
  String get showEmail;
  String get showSecondaryEmail;
  String get showPhone;
  String get showDescription;
  String get name;
  String get email;
  String get secondaryEmail;
  String get address;
  String get phoneType;
  String get emailType;
  String get phoneNumber;
  String get fantasyName;
  String get descriptionField;
  bool get isLegalPerson;
  bool get isEditable;
  bool get visibility;
  bool get hasSecondaryEmail;
  String get documentType;
  String get documentNumber;
}

class ClientInfoView<ViewModel extends ClientInfoViewModelProtocol>
    extends StatelessWidget {
  final ViewModel viewModel;

  final String? emailErrorText;
  final String? secondaryEmailErrorText;
  final String? nameErrorText;
  final String? phoneNumberErrorText;
  final Function(String name)? updateName;
  final Function(String email)? updateEmail;
  final Function(String email)? updateSecondaryEmail;
  final Function(String phone)? updatePhone;
  final Function(String? description)? updateDescription;
  final String? counterText;

  const ClientInfoView({
    super.key,
    this.updateName,
    this.updateEmail,
    this.updateSecondaryEmail,
    this.counterText,
    this.updatePhone,
    this.nameErrorText,
    this.emailErrorText,
    this.secondaryEmailErrorText,
    this.updateDescription,
    this.phoneNumberErrorText,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Column(
      children: [
        DetailRow(
          title: l10n.nameInputTitle,
          body: viewModel.showName,
          iconPath: Constants.icCompanyPath,
          maxLines: 1,
        ),
        TextFieldVisible(
          title: l10n.clientFlowNewNameInputLabel,
          initialTextValue: viewModel.name,
          errorText: nameErrorText,
          onChanged: updateName,
          isVisibility: viewModel.visibility,
        ),
        DetailRow(
          title: l10n.clientFlowfantasyNameInputLabel,
          body: viewModel.fantasyName,
          iconPath: Constants.icCompanyPath,
          maxLines: 1,
        ).visibility(viewModel.isLegalPerson),
        DetailRow(
          title: viewModel.documentType,
          body: viewModel.documentNumber,
          iconPath: Constants.icBagProfilePath,
        ),
        DetailRow(
          title: l10n.addressInputTitle,
          body: viewModel.address,
          iconPath: Constants.icLocalPath,
        ),
        DetailRow(
          title: viewModel.emailType,
          body: viewModel.showEmail,
          iconPath: Constants.icMailPath,
        ),
        TextFieldVisible(
          title: l10n.clientFlowNewEmailInputTitle,
          initialTextValue: viewModel.email,
          errorText: emailErrorText,
          keyboardType: TextInputType.emailAddress,
          isVisibility: viewModel.isEditable,
          onChanged: updateEmail,
        ),
        Visibility(
          visible: viewModel.hasSecondaryEmail || viewModel.isEditable,
          child: DetailRow(
            title: l10n.clientSecondaryEmailLabel,
            body: viewModel.showSecondaryEmail,
            iconPath: Constants.icMailPath,
          ),
        ),
        TextFieldVisible(
          title: l10n.clientFlowNewEmailInputTitle,
          initialTextValue: viewModel.secondaryEmail,
          errorText: secondaryEmailErrorText,
          keyboardType: TextInputType.emailAddress,
          isVisibility: viewModel.isEditable,
          onChanged: updateSecondaryEmail,
        ),
        DetailRow(
          title: viewModel.phoneType,
          body: viewModel.showPhone,
          iconPath: Constants.icTelephonePath,
        ),
        TextFieldVisible(
          onChanged: updatePhone,
          title: l10n.newPhoneLabel,
          initialTextValue: viewModel.phoneNumber,
          errorText: phoneNumberErrorText,
          keyboardType: TextInputType.number,
          formatter: [PhoneNumberMaskTextInputFormatter()],
          isVisibility: viewModel.isEditable,
        ),
        DetailRow(
          title: l10n.clientFlowDefaultDescriptionFieldInputLabel,
          body: viewModel.showDescription,
          iconPath: Constants.icSheet,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: DefaultTextArea(
            initialValue: viewModel.descriptionField,
            radius: 28,
            onChanged: updateDescription,
            hintText: l10n.clientFlowInsertDescriptionInputLabel,
            counterText: counterText,
          ).visibility(viewModel.isEditable),
        ),
        const SizedBox(height: 80)
      ],
    );
  }
}
