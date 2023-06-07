import 'package:flutter/material.dart';

import '../../../shared/components/detail_row.dart';
import '../../../shared/components/gradient_button.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../../support/utils/mask_formatters.dart';
import '../components/text_field_visible.dart';

abstract class ProfileAccountViewModelProtocol extends ChangeNotifier {
  bool get isLoading;
  bool get isEditMode;
  bool get hasNotCompany;
  bool get isLoadingSwitch;
  bool get switchValue;
  List<String> get statesAcronym;

  String get crmState;
  String get crmNumber;
  String get crmFormated;
  String get email;
  String get name;
  String get phone;
  String get documentNumber;
  String get enterpriseName;
  String? get errorTextCrmNumber;
  String? get errorTextCrmUf;
  String? get errorTextPhone;

  void updateAllData();
  void didTapSwitchEditMode();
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

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: viewModel.didTapNavigatePrevious,
      child: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return DefaultNewScaffold(
            actions: [
              _closeEditFieldWidget(),
            ],
            floatingActionButton: _saveOrEditChangesButtonWidget().placeholder(
              isLoading: viewModel.isLoading,
            ),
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
                        body: viewModel.isEditMode ? '' : viewModel.phone,
                        title: l10n.phoneInputTitle,
                        iconPath: Constants.icTelephonePath,
                      ).placeholder(isLoading: viewModel.isLoading),
                      TextFieldVisible(
                        title: l10n.newPhoneLabel,
                        initialTextValue: viewModel.phone,
                        errorText: viewModel.errorTextPhone,
                        keyboardType: TextInputType.number,
                        formatter: MaskFormatters.phoneNumberMask,
                        isVisibility: viewModel.isEditMode,
                        onChanged: viewModel.updatePhoneNumber,
                      ).placeholder(isLoading: viewModel.isLoading),
                      DetailRow(
                        body: viewModel.isEditMode ? '' : viewModel.crmFormated,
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
                      const SizedBox(height: 60),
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

  Widget _closeEditFieldWidget() {
    if (viewModel.isEditMode) {
      return IconButton(
        icon: const Icon(Icons.close, color: AppColors.white),
        onPressed: viewModel.didTapSwitchEditMode,
      );
    }
    return const SizedBox.shrink();
  }

  Widget _saveOrEditChangesButtonWidget() {
    final l10n = Localize.instance.l10n;

    if (viewModel.isEditMode) {
      return GradientButton(
        endColor: AppColors.green,
        startColor: AppColors.green,
        onPressed: viewModel.updateAllData,
        borderRadius: BorderRadius.circular(32),
        child: Text(
          l10n.saveChanges,
          style: AppFonts.golosTextMedium(16, AppColors.white),
        ),
      );
    }
    return GradientButton(
      flat: true,
      endColor: AppColors.white,
      flatColor: AppColors.white,
      startColor: AppColors.white,
      flatBorderColor: Colors.green,
      onPressed: viewModel.didTapSwitchEditMode,
      borderRadius: BorderRadius.circular(32),
      child: Text(
        l10n.myAccountEditInformationsInputTitle,
        style: AppFonts.golosTextMedium(14, AppColors.green),
      ),
    );
  }

  Widget _formCrmWidget() {
    if (!viewModel.isEditMode) return const SizedBox.shrink();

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
                child: Column(
                  children: [
                    TextFormField(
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
                          borderRadius: BorderRadius.circular(32),
                        ),
                      ),
                    ),
                    Text(
                      viewModel.errorTextCrmNumber ?? '',
                      style: AppFonts.golosTextMedium(14, AppColors.lightRed),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    DropdownButtonFormField(
                      value: viewModel.crmState,
                      alignment: Alignment.topCenter,
                      icon: const Icon(Icons.keyboard_arrow_down),
                      decoration: InputDecoration(
                        labelText: l10n.myAccountFederativeUnitInputLabel,
                        labelStyle: AppFonts.golosTextRegular(14, AppColors.grey),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(32),
                        ),
                      ),
                      menuMaxHeight: 200,
                      onChanged: viewModel.updateCrmState,
                      items: viewModel.statesAcronym.map((states) {
                        return DropdownMenuItem(
                          value: states,
                          child: Text(
                            states,
                            style: AppFonts.golosTextRegular(14, AppColors.grey),
                          ),
                        );
                      }).toList(),
                    ),
                    Text(
                      viewModel.errorTextCrmUf ?? '',
                      style: AppFonts.golosTextMedium(14, AppColors.lightRed),
                    ),
                  ],
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
// TODO : Por hora comentamos esse trechos pois o time Caveo esta remodelando as regras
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
