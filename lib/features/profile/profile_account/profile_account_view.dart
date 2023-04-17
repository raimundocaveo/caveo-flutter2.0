import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../../../shared/components/detail_row.dart';
import '../../../shared/components/gradient_button.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/list_tile_switch.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/localize.dart';
import '../components/text_field_visible.dart';

abstract class ProfileAccountViewModelProtocol extends ChangeNotifier {
  bool get isLoading;
  bool get isEditMode;
  bool get hasNotCompany;
  bool get isLoadingSwitch;
  bool get switchValue;

  String get crm;
  String get email;
  String get name;
  String get phone;
  String get documentNumber;
  String get enterpriseName;
  String? get errorTextCrm;
  String? get errorTextPhone;

  MaskTextInputFormatter get formatterPhone;

  void updateAllData();
  void didTapEditProfile();
  void didTapMoreInformations();
  void didTapSwitch(bool? state);
  Future<bool> didTapNavigatePrevious();
  void updateCRMNumber(String newValueCRM);
  void updatePhoneNumber(String newValuePhone);
}

class ProfileAccountView extends StatelessWidget {
  final l10n = Localize.instance.l10n;
  final ProfileAccountViewModelProtocol viewModel;

  ProfileAccountView({super.key, required this.viewModel});

  Widget get visibleButtonSaveWidget {
    final l10n = Localize.instance.l10n;

    if (viewModel.isEditMode) {
      return GradientButton(
        onPressed: viewModel.updateAllData,
        endColor: ApplicationColors.baseBlue02,
        borderRadius: BorderRadius.circular(32.0),
        startColor: ApplicationColors.baseBlue01,
        child: Text(
          l10n.saveChanges,
          style: ApplicationTypography.labelButtonText,
        ),
      );
    }
    return const SizedBox();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: viewModel.didTapNavigatePrevious,
      child: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return DefaultNewScaffold(
            actions: [
              IconButton(
                onPressed: viewModel.didTapEditProfile,
                icon: _closeEditFieldWidget(viewModel.isEditMode),
              ),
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
                      /* 
                      TODO : Por hora comentamos esse trechos pois o time Caveo esta remodelando as regras
                      const SizedBox(height: 12),
                      _companySwitchWidget(),
                      const Divider(),
                       */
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
    const color = ApplicationColors.white;

    if (isCloseField) {
      return const Icon(Icons.close, color: color);
    }

    return const Icon(Icons.edit, color: color);
  }

  Widget _companySwitchWidget() {
    if (viewModel.hasNotCompany) return const SizedBox.shrink();

    return ListTileSwitch(
      isLoading: viewModel.isLoadingSwitch,
      leadingIcon: FontAwesomeIcons.userGear,
      title: l10n.isThecompanyActiveInputTitle,
      subtitle: l10n.clickForInformationMessage,
      onTap: viewModel.didTapMoreInformations,
      switchValue: viewModel.switchValue,
      onChangedSwitch: viewModel.didTapSwitch,
    ).placeholder(isLoading: viewModel.isLoading);
  }
}
