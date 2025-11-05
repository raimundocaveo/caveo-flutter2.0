import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../design-system/tokens.dart';
import '../../localization/localization.dart';
import '../../shared/components/detail_row.dart';
import '../../support/components/default_new_scaffold.dart';
import '../../support/components/default_text_form_field.dart';
import '../../support/components/loading_button_placeholder.dart';
import '../../support/extensions/widget_extension.dart';
import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
import '../../support/utils/constants.dart';
import '../../support/utils/localize.dart';
import '../../support/utils/mask_formatters.dart';

abstract class RegisterCompanyViewModelProtocol with ChangeNotifier {
  PageController get pageController;
  bool get hasSecondaryEmail;

  String get cnpjNumber;
  String get companyName;
  String get fullAddress;
  String get address;
  String get addressNumber;
  String get financialContact;
  String get financialEmail;
  String? get secondaryEmail;
  double get progress;
  String get continueOrFinalizeForm;
  String? get comercialName;
  String? get situation;
  String? get addressComplement;
  String? get activityDescription;
  String? get errorTextField;
  String? get secondTextFieldError;

  bool get isLoading;

  void updateCnpj(String cnpjNumber);
  void updateAddress(String address);
  void updateAddressNumber(String addressNumber);
  void updateFinancialEmail(String financialEmail);
  void updateSecondaryEmail(String email);
  void updateFinancialPhone(String financialPhone);
  void updateFinancialContact(String financialContact);
  void updateAddressComplement(String addressComplement);
  void toggleSecondaryEmail(bool isEnabled);

  void didTapNextQuestion();
  void didTapPreviousQuestion();
  Future<bool> didTapCloseForm();
}

class RegisterCompanyView extends StatelessWidget {
  final RegisterCompanyViewModelProtocol viewModel;
  const RegisterCompanyView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      onTap: viewModel.didTapPreviousQuestion,
      title: l10n.registerPersonRegisterTitle,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: PopScope(
          onPopInvokedWithResult: (didPop, result) {
            if (didPop) {
              context.pop();
            }
          },
          child: AnimatedBuilder(
            animation: viewModel,
            builder: (_, _) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 20),
                  LinearProgressIndicator(
                    minHeight: 2,
                    backgroundColor: AppColors.whiteGrey12,
                    value: viewModel.progress,
                    color: Tokens.colors.brand.s700,
                  ),
                  Expanded(
                    child: PageView(
                      controller: viewModel.pageController,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        DefaultTextFormField(
                          onChange: viewModel.updateCnpj,
                          initialText: l10n.registerCompanyRegisterInputTitle,
                          initialValue: viewModel.cnpjNumber,
                          hintText: l10n.registerCompanyTypeCnpjInputHint,
                          errorText: viewModel.errorTextField,
                          inputFormaters: [MaskFormatters.cnpjFormatter],
                          keyboardType: TextInputType.number,
                        ),
                        ListView(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 20,
                                bottom: 24,
                              ),
                              child: Text(
                                l10n.registerCompanyConfirmDataTitle,
                                style: AppFonts.golosTextSemiBold(
                                  16,
                                  AppColors.black,
                                ),
                              ),
                            ),
                            DetailRow(
                              title: viewModel.companyName,
                              body: viewModel.comercialName ?? '',
                              iconPath: Constants.icCompanyPath,
                            ),
                            DetailRow(
                              title: l10n.registerCompanyActivityTitle,
                              body: viewModel.activityDescription ?? '',
                              iconPath: Constants.icCompanyActivityPath,
                            ).visibility(
                              viewModel.activityDescription?.isNotEmpty ??
                                  false,
                            ),
                            const SizedBox(height: 8),
                            DetailRow(
                              title: l10n.registerCompanyAddressTitle,
                              body: viewModel.fullAddress,
                              iconPath: Constants.icLocalPath,
                            ),
                          ],
                        ),
                        DefaultTextFormField(
                          onChange: viewModel.updateAddress,
                          maxLength: 60,
                          errorText: viewModel.errorTextField,
                          initialText:
                              l10n.registerPersonCompleteInfoAddressInputTitle,
                          initialValue: viewModel.address,
                          hintText: l10n.registerPersonAddressInputHint,
                        ),
                        DefaultTextFormField(
                          onChange: viewModel.updateAddressNumber,
                          maxLength: 10,
                          initialText: l10n.registerPersonTypeNumberInputTitle,
                          initialValue: viewModel.addressNumber,
                          errorText: viewModel.errorTextField,
                          hintText: l10n.registerPersonAddressNumberInputHint,
                        ),
                        DefaultTextFormField(
                          onChange: viewModel.updateAddressComplement,
                          maxLength: 10,
                          initialText:
                              l10n.registerPersonTypeComplementInputTitle,
                          initialValue: viewModel.addressComplement,
                          errorText: viewModel.errorTextField,
                          hintText:
                              l10n.registerPersonAddressComplementInputHint,
                        ),
                        DefaultTextFormField(
                          onChange: viewModel.updateFinancialContact,
                          errorText: viewModel.errorTextField,
                          initialText:
                              l10n.registerCompanyFinancialContactInputTitle,
                          initialValue: viewModel.financialContact,
                          hintText: l10n.registerPersonClientNameInputHint,
                        ),
                        _buildEmailForm(l10n),
                        DefaultTextFormField(
                          onChange: viewModel.updateFinancialPhone,
                          errorText: viewModel.errorTextField,
                          initialText: l10n.registerCompanyFinancialPhoneTitle,
                          hintText: l10n.registerPersonPhoneNumberInputHint,
                          inputFormaters: [MaskFormatters.phoneNumberMask],
                          keyboardType: TextInputType.number,
                        ),
                      ],
                    ),
                  ),
                  OutlinedButton(
                    onPressed: viewModel.didTapNextQuestion,
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Tokens.colors.brand.s700,
                      side: BorderSide(color: Tokens.colors.brand.s700),
                    ),
                    child: _buildTextInfoWidget(),
                  ),
                  SizedBox(height: Tokens.spacing.s32),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildEmailForm(Localization l10n) {
    if (viewModel.hasSecondaryEmail) return _multipleEmailsForm(l10n);
    return _singleEmailForm(l10n);
  }

  Widget _buildTextInfoWidget() {
    if (viewModel.isLoading) return const LoadingButtonPlaceholder();

    return Text(
      (viewModel.continueOrFinalizeForm),
      style: AppFonts.golosTextMedium(16, AppColors.white),
    );
  }

  Widget _singleEmailForm(Localization l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DefaultTextFormField(
          onChange: viewModel.updateFinancialEmail,
          errorText: viewModel.errorTextField,
          initialText: l10n.registerCompanyFinancialEmailInputTitle,
          initialValue: viewModel.financialEmail,
          hintText: l10n.registerPersonEmailInputHint,
          keyboardType: TextInputType.emailAddress,
          fillSpace: false,
        ),
        TextButton(
          onPressed: () => viewModel.toggleSecondaryEmail(true),
          child: Text(
            l10n.clientAddSecondaryEmailInputTitle,
            style: AppFonts.golosTextMedium(16, AppColors.baseBlue01),
          ),
        ),
        const Spacer(flex: 2),
      ],
    );
  }

  Widget _multipleEmailsForm(Localization l10n) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DefaultTextFormField(
            onChange: viewModel.updateFinancialEmail,
            errorText: viewModel.errorTextField,
            initialText: l10n.registerCompanyFinancialEmailInputTitle,
            initialValue: viewModel.financialEmail,
            hintText: l10n.registerPersonEmailInputHint,
            keyboardType: TextInputType.emailAddress,
            fillSpace: false,
          ),
          DefaultTextFormField(
            onChange: viewModel.updateSecondaryEmail,
            errorText: viewModel.secondTextFieldError,
            initialText: '',
            initialValue: viewModel.secondaryEmail,
            hintText: l10n.clientSecondaryEmailLabel,
            keyboardType: TextInputType.emailAddress,
            fillSpace: false,
          ),
          TextButton(
            onPressed: () => viewModel.toggleSecondaryEmail(false),
            child: Text(
              l10n.clientRemoveSecondaryEmailInputTitle,
              style: AppFonts.golosTextMedium(16, AppColors.baseBlue01),
            ),
          ),
        ],
      ),
    );
  }
}
