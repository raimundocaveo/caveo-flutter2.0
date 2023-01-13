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
  bool get isEditMode;
  String? get errorTextCrm;
  String get documentNumber;
  String get enterpriseName;
  String? get errorTextPhone;
  MaskTextInputFormatter get formatterPhone;

  void updateAllData();
  void didTapEditProfile();
  Future<bool> didTapNavigatePrevious();
  void updateCRMNumber(String newValueCRM);
  void updatePhoneNumber(String newValuePhone);
}

class ProfileAccountView extends StatelessWidget {
  final ProfileAccountViewModelProtocol viewModel;

  const ProfileAccountView({super.key, required this.viewModel});

  Widget get visibleButtonSaveWidget {
    final l10n = Localize.instance.l10n;

    if (viewModel.isEditMode) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: GradientButton(
          onPressed: viewModel.updateAllData,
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
      onWillPop: viewModel.didTapNavigatePrevious,
      child: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return DefaultScaffold(
            actions: [
              InkWell(onTap: viewModel.didTapEditProfile, child: _closeEditFieldWidget(viewModel.isEditMode)),
            ],
            floatingActionButton: visibleButtonSaveWidget.placeholder(isLoading: viewModel.isLoading),
            title: l10n.myAccountTitle,
            body: AnimatedBuilder(
              animation: viewModel,
              builder: (_, __) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ListView(
                    children: [
                      const SizedBox(height: 12),
                      Text(
                        l10n.personalDataLabel,
                        textAlign: TextAlign.center,
                        style: ApplicationTypography.titleLogin,
                      ).placeholder(isLoading: viewModel.isLoading),
                      const SizedBox(height: 12),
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
                      ).placeholder(isLoading: viewModel.isLoading),
                      TextFieldVisible(
                        title: l10n.newPhoneLabel,
                        initialTextValue: viewModel.phone,
                        errorText: viewModel.errorTextPhone,
                        keyboardType: TextInputType.number,
                        formatter: viewModel.formatterPhone,
                        isVisibility: viewModel.isEditMode,
                        onChanged: viewModel.updatePhoneNumber,
                      ).placeholder(isLoading: viewModel.isLoading),
                      DetailRow(
                        body: viewModel.crm,
                        title: l10n.crmLabel,
                        icon: Icons.account_box_rounded,
                      ).placeholder(isLoading: viewModel.isLoading),
                      TextFieldVisible(
                        title: l10n.crmInputLabel,
                        initialTextValue: viewModel.crm,
                        keyboardType: TextInputType.name,
                        errorText: viewModel.errorTextCrm,
                        isVisibility: viewModel.isEditMode,
                        onChanged: viewModel.updateCRMNumber,
                        formatter: LengthLimitingTextInputFormatter(9),
                      ).placeholder(isLoading: viewModel.isLoading),
                      const Divider(),
                      Text(
                        l10n.legalDataLabel,
                        textAlign: TextAlign.center,
                        style: ApplicationTypography.titleLogin,
                      ).placeholder(isLoading: viewModel.isLoading),
                      const SizedBox(height: 16),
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
                      const SizedBox(height: 80),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget _closeEditFieldWidget(bool isCloseField) {
    return isCloseField ? const Icon(Icons.close) : const Icon(Icons.edit);
  }
}
