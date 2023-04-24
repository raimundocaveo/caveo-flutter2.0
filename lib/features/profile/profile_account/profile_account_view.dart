import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../../../shared/components/detail_row.dart';
import '../../../shared/components/gradient_button.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../components/text_field_visible.dart';

abstract class ProfileAccountViewModelProtocol extends ChangeNotifier {
  bool get isLoading;
  bool get isEditMode;
  bool get hasNotCompany;
  bool get isLoadingSwitch;
  bool get switchValue;

  String get crmState;
  String get crmNumber;
  String get crmFormated;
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
  void updateCrmState(String? newCrmState);
  void updateCrmNumber(String newCrmNumber);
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
        endColor: AppColors.green,
        borderRadius: BorderRadius.circular(32.0),
        startColor: AppColors.green,
        child: Text(
          l10n.saveChanges,
          style: AppFonts.golosTextMedium(16, AppColors.white),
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
              _closeEditFieldWidget(viewModel.isEditMode),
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
                        style: AppFonts.golosTextSemiBold(20, AppColors.darkGrey04),
                      ).placeholder(isLoading: viewModel.isLoading),
                      const SizedBox(height: 12),
                      DetailRow(
                        body: viewModel.name,
                        title: l10n.nameInputTitle,
                        iconPath: Constants.icProfilePath,
                      ).placeholder(isLoading: viewModel.isLoading),
                      DetailRow(
                        body: viewModel.email,
                        iconPath: Constants.icMailPath,
                        title: l10n.emailInputTitle,
                      ).placeholder(isLoading: viewModel.isLoading),
                      DetailRow(
                        body: !viewModel.isEditMode ? viewModel.phone : '',
                        title: l10n.phoneInputTitle,
                        iconPath: Constants.icTelephonePath,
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
                        body: !viewModel.isEditMode ? viewModel.crmFormated : '',
                        title: l10n.crmLabel,
                        iconPath: Constants.icDocumentProfilePath,
                      ).placeholder(isLoading: viewModel.isLoading),
                      _formCrmWidget(),
                      const SizedBox(height: 16),
                      const Divider(),
                      const SizedBox(height: 20),
                      Text(
                        l10n.legalDataLabel,
                        textAlign: TextAlign.center,
                        style: AppFonts.golosTextSemiBold(20, AppColors.darkGrey04),
                      ).placeholder(isLoading: viewModel.isLoading),
                      const SizedBox(height: 28),
                      DetailRow(
                        iconPath: Constants.icCompanyPath,
                        title: l10n.enterpriseLabel,
                        body: viewModel.enterpriseName,
                      ).placeholder(isLoading: viewModel.isLoading),
                      DetailRow(
                        iconPath: Constants.icBagProfilePath,
                        title: l10n.cnpjLabel,
                        body: viewModel.documentNumber,
                      ).placeholder(isLoading: viewModel.isLoading),
                      const SizedBox(height: 40),
                      _saveChangesButtomWidget(),
                      const SizedBox(height: 40),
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
    if (isCloseField) {
      return IconButton(
        icon: const Icon(Icons.close, color: AppColors.white),
        onPressed: viewModel.didTapEditProfile,
      );
    }
    return const SizedBox.shrink();
  }

  Widget _saveChangesButtomWidget() {
    if (viewModel.isEditMode) return const SizedBox.shrink();

    return GradientButton(
      flat: true,
      flatBorderColor: Colors.green,
      endColor: AppColors.transparent,
      startColor: AppColors.transparent,
      onPressed: viewModel.didTapEditProfile,
      borderRadius: BorderRadius.circular(28),
      child: Text(
        l10n.myAccountEditInformationsInputTitle,
        style: AppFonts.golosTextMedium(14, AppColors.green),
      ),
    );
  }

  Widget _formCrmWidget() {
    if (!viewModel.isEditMode) return const SizedBox.shrink();
    final states = [
      'AC',
      'AM',
      'AP',
      'PA',
      'RO',
      'RR',
      'TO',
      'AL',
      'BA',
      'CE',
      'MA',
      'PB',
      'PE',
      'PI',
      'RN',
      'SE',
      'DF',
      'GO',
      'MT',
      'MS',
      'ES',
      'MG',
      'RJ',
      'SP',
      'PR',
      'RS',
      'SC'
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                flex: 3,
                child: TextFormField(
                  onChanged: viewModel.updateCrmNumber,
                  keyboardType: TextInputType.number,
                  initialValue: viewModel.crmNumber,
                  textAlignVertical: TextAlignVertical.top,
                  style: AppFonts.golosTextRegular(14, AppColors.grey),
                  decoration: InputDecoration(
                    label: Text(
                      l10n.crmInputLabel,
                      style: AppFonts.golosTextRegular(14, AppColors.grey),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                  ),
                ),
              ),
              const Spacer(),
              Expanded(
                flex: 2,
                child: DropdownButtonFormField(
                  value: viewModel.crmState,
                  icon: const Icon(Icons.keyboard_arrow_down),
                  alignment: Alignment.topCenter,
                  decoration: InputDecoration(
                    labelStyle: AppFonts.golosTextRegular(14, AppColors.grey),
                    labelText: l10n.myAccountFederativeUnitInputLabel,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(32),
                    ),
                  ),
                  menuMaxHeight: 200,
                  onChanged: viewModel.updateCrmState,
                  items: states.map((states) {
                    return DropdownMenuItem(
                      value: states,
                      child: Text(
                        states,
                        style: AppFonts.golosTextRegular(14, AppColors.grey),
                      ),
                    );
                  }).toList(),
                ),
              )
            ],
          ),
          Text(
            viewModel.errorTextCrm ?? '',
            style: AppFonts.golosTextMedium(14, AppColors.lightRed),
          ),
        ],
      ),
    );
  }
}
  // Widget _companySwitchWidget() {
  //   if (viewModel.hasNotCompany) return const SizedBox.shrink();

  //   return ListTileSwitch(
  //     isLoading: viewModel.isLoadingSwitch,
  //     leadingIcon: FontAwesomeIcons.userGear,
  //     title: l10n.isThecompanyActiveInputTitle,
  //     subtitle: l10n.clickForInformationMessage,
  //     onTap: viewModel.didTapMoreInformations,
  //     switchValue: viewModel.switchValue,
  //     onChangedSwitch: viewModel.didTapSwitch,
  //   ).placeholder(isLoading: viewModel.isLoading);
  // }
