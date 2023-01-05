import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../../../shared/components/detail_row.dart';
import '../../../shared/components/gradient_button.dart';
import '../../../support/components/default_scaffold.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/localize.dart';
import '../components/text_field_visible.dart';

abstract class ProfileAccountViewModelProtocol extends ChangeNotifier {
  String get crm;
  String get name;
  String get email;
  String get phone;
  bool get isLoading;
  bool get visibleCRM;
  bool get visiblePhone;
  String? get errorText;
  String get newValueCRM;
  String get newValuePhone;
  String get documentNumber;
  String get enterpriseName;
  MaskTextInputFormatter get formatterPhone;

  void saveInfo();
  bool previous();
  void validateFields();
  void onTapEditCRM();
  void onTapEditPhone();
  void updateCRMNumber(String value);
  void updatePhoneNumber(String value);
}

class ProfileAccountView extends StatelessWidget {
  final ProfileAccountViewModelProtocol viewModel;

  const ProfileAccountView({super.key, required this.viewModel});

  Widget get visibleButtonSave {
    final l10n = Localize.instance.l10n;

    if (viewModel.visibleCRM || viewModel.visiblePhone) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: GradientButton(
          onPressed: viewModel.validateFields,
          endColor: ApplicationColors.baseBlue02,
          borderRadius: BorderRadius.circular(32.0),
          startColor: ApplicationColors.baseBlue01,
          child: Text(
            l10n.saveChanges,
            style: ApplicationTypography.labelButtonText,
          ),
        ),
      );
    }
    return const SizedBox();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return WillPopScope(
      onWillPop: () async => viewModel.previous(),
      child: DefaultScaffold(
        title: l10n.myAccountTitle,
        body: AnimatedBuilder(
          animation: viewModel,
          builder: (context, snapshot) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ListView(
                children: [
                  const SizedBox(height: 10),
                  Text(
                    l10n.personalDataLabel,
                    textAlign: TextAlign.center,
                    style: ApplicationTypography.titleLogin,
                  ).placeholder(isLoading: viewModel.isLoading),
                  const SizedBox(height: 10),
                  DetailRow(
                    icon: Icons.person,
                    body: viewModel.name,
                    title: l10n.nameInputTitle,
                  ).placeholder(isLoading: viewModel.isLoading),
                  DetailRow(
                    icon: Icons.email,
                    body: viewModel.email,
                    title: l10n.emailInputTitle,
                  ).placeholder(isLoading: viewModel.isLoading),
                  DetailRow(
                    body: viewModel.phone,
                    title: l10n.phoneInputTitle,
                    icon: Icons.phone_android_sharp,
                    trailing: IconButton(
                      onPressed: viewModel.onTapEditPhone,
                      icon: _closeEditField(viewModel.visiblePhone),
                    ),
                  ).placeholder(isLoading: viewModel.isLoading),
                  TextFieldVisible(
                    title: l10n.newPhoneLabel,
                    errorText: viewModel.errorText,
                    visible: viewModel.visiblePhone,
                    keyboardType: TextInputType.number,
                    formatter: viewModel.formatterPhone,
                    onChanged: viewModel.updatePhoneNumber,
                  ).placeholder(isLoading: viewModel.isLoading),
                  DetailRow(
                    body: viewModel.crm,
                    title: l10n.crmLabel,
                    icon: Icons.account_box_rounded,
                    trailing: IconButton(
                      onPressed: viewModel.onTapEditCRM,
                      icon: _closeEditField(viewModel.visibleCRM),
                    ),
                  ).placeholder(isLoading: viewModel.isLoading),
                  TextFieldVisible(
                    title: l10n.crmInputLabel,
                    visible: viewModel.visibleCRM,
                    onChanged: viewModel.updateCRMNumber,
                    keyboardType: TextInputType.name,
                    formatter: LengthLimitingTextInputFormatter(8),
                  ).placeholder(isLoading: viewModel.isLoading),
                  const Divider(),
                  Text(
                    l10n.legalDataLabel,
                    textAlign: TextAlign.center,
                    style: ApplicationTypography.titleLogin,
                  ).placeholder(isLoading: viewModel.isLoading),
                  const SizedBox(height: 10),
                  DetailRow(
                    icon: Icons.business,
                    title: l10n.enterpriseLabel,
                    body: viewModel.enterpriseName,
                  ).placeholder(isLoading: viewModel.isLoading),
                  DetailRow(
                    icon: Icons.receipt,
                    title: l10n.cnpjLabel,
                    body: viewModel.documentNumber,
                  ).placeholder(isLoading: viewModel.isLoading),
                  const Expanded(child: SizedBox(height: 45)),
                  const Expanded(child: SizedBox()),
                  visibleButtonSave.placeholder(isLoading: viewModel.isLoading)
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _closeEditField(bool isCloseField) {
    return isCloseField ? const Icon(Icons.close) : const Icon(Icons.edit);
  }
}
