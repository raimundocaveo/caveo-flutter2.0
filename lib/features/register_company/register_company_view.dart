import 'package:flutter/material.dart';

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

  String? get situation;
  String? get cnpjNumber;
  String? get comercialName;
  String? get companyName;
  String? get fullAddress;
  String? get address;
  String? get activity;
  String? get addressNumber;
  String? get addressComplement;
  String? get financialContact;
  String? get financialEmail;
  double get progress;

  bool get isLoading;
  bool get isFinalStep;

  String? get errorTextField;

  void updateCnpj(String cnpjNumber);
  void updateAddress(String address);
  void updateAddressNumber(String addressNumber);
  void updateAddressComplement(String addressComplement);
  void updateFinancialContact(String financialContact);
  void updateFinancialEmail(String financialEmail);
  void updateFinancialPhone(String financialPhone);

  void didTapNextQuestion();
  void didTapPreviousQuestion();
  void didTapSubmitForm();
  Future<bool> didTapCloseForm();
}

class RegisterCompanyView extends StatelessWidget {
  final l10n = Localize.instance.l10n;
  final RegisterCompanyViewModelProtocol viewModel;
  RegisterCompanyView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      onTap: viewModel.didTapPreviousQuestion,
      title: l10n.registerPersonRegisterTitle,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: WillPopScope(
          onWillPop: viewModel.didTapCloseForm,
          child: AnimatedBuilder(
            animation: viewModel,
            builder: (_, __) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 20),
                  LinearProgressIndicator(
                    minHeight: 2,
                    backgroundColor: AppColors.whiteGrey,
                    value: viewModel.progress,
                    color: AppColors.green,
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
                              padding: const EdgeInsets.only(top: 20, bottom: 24),
                              child: Text(
                                l10n.registerCompanyConfirmDataTitle,
                                style: AppFonts.golosTextSemiBold(16, AppColors.black),
                              ),
                            ),
                            DetailRow(
                              title: viewModel.companyName ?? '',
                              body: viewModel.comercialName ?? '',
                              iconPath: Constants.icCompanyPath,
                            ),
                            DetailRow(
                              title: l10n.registerCompanyActivityTitle,
                              body: viewModel.activity ?? '',
                              iconPath: Constants.icCompanyActivityPath,
                            ).visibility(viewModel.activity?.isNotEmpty ?? false),
                            const SizedBox(height: 8),
                            DetailRow(
                              title: l10n.registerCompanyAddressTitle,
                              body: viewModel.fullAddress ?? '',
                              iconPath: Constants.icLocalPath,
                            ),
                          ],
                        ),
                        DefaultTextFormField(
                          onChange: viewModel.updateAddress,
                          errorText: viewModel.errorTextField,
                          initialText: l10n.registerPersonCompleteInfoAddressInputTitle,
                          initialValue: viewModel.address,
                          hintText: l10n.registerPersonAddressInputHint,
                        ),
                        DefaultTextFormField(
                          onChange: viewModel.updateAddressNumber,
                          initialText: l10n.registerPersonTypeNumberInputTitle,
                          initialValue: viewModel.addressNumber,
                          errorText: viewModel.errorTextField,
                          hintText: l10n.registerPersonAddressNumberInputHint,
                        ),
                        DefaultTextFormField(
                          onChange: viewModel.updateAddressComplement,
                          initialText: l10n.registerPersonTypeComplementInputTitle,
                          initialValue: viewModel.addressComplement,
                          errorText: viewModel.errorTextField,
                          hintText: l10n.registerPersonAddressComplementInputHint,
                        ),
                        DefaultTextFormField(
                          onChange: viewModel.updateFinancialContact,
                          errorText: viewModel.errorTextField,
                          initialText: l10n.registerCompanyFinancialContactInputTitle,
                          initialValue: viewModel.financialContact,
                          hintText: l10n.registerPersonClientNameInputHint,
                        ),
                        DefaultTextFormField(
                            onChange: viewModel.updateFinancialEmail,
                            errorText: viewModel.errorTextField,
                            initialText: l10n.registerCompanyFinancialEmailInputTitle,
                            initialValue: viewModel.financialEmail,
                            hintText: l10n.registerPersonEmailInputHint,
                            keyboardType: TextInputType.emailAddress),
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
                    onPressed: viewModel.isFinalStep ? viewModel.didTapSubmitForm : viewModel.didTapNextQuestion,
                    style: OutlinedButton.styleFrom(
                      backgroundColor: AppColors.green,
                      side: const BorderSide(color: AppColors.green),
                    ),
                    child: _buildTextInfo(),
                  ),
                  const SizedBox(height: 20)
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildTextInfo() {
    if (viewModel.isLoading) {
      return const LoadingButtonPlaceholder();
    }
    return Text((viewModel.isFinalStep ? l10n.registerPersonFinalizeInputTitle : l10n.registerPersonContinueInputTitle),
        style: AppFonts.golosTextMedium(16, AppColors.white));
  }
}
