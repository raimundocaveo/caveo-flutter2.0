import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../design-system/tokens.dart';
import '../../design-system/ui/button.dart';
import '../../support/components/default_new_scaffold.dart';
import '../../support/components/default_text_form_field.dart';
import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
import '../../support/utils/localize.dart';
import '../../support/utils/mask_formatters.dart';
import 'address_form/address_form_view.dart';

abstract class RegisterPersonViewModelProtocol with ChangeNotifier {
  bool get hasSecondaryEmail;
  PageController get pageController;
  String? get errorTextField;
  String? get secondTextFieldError;
  String? get cpf;
  double get progress;
  String? get zipCode;
  String? get addressNumber;
  String? get addressComplement;
  String? get clientName;
  String? get clientEmail;
  String? get clientSecondaryEmail;
  bool get isFinalStep;
  bool get isLoading;

  AddressFormViewModelProtocol get addressFormViewModel;

  void updateCpf(String cpf);
  void updateZipCode(String zipCode);
  void updateAddressNumber(String addressNumber);
  void updateAddressComplement(String addressComplement);
  void updateClientName(String clientName);
  void updateClientEmail(String clientEmail);
  void updateClientSecondaryEmail(String email);
  void updatePhoneNumber(String phoneNumber);
  void didTapNextQuestion();
  void didTapPreviousQuestion();
  void didTapSubmitForm();
  void toggleSecondaryEmail(bool isEnabled);
  Future<bool> didTapCloseForm();
}

class RegisterPersonView extends StatelessWidget {
  final RegisterPersonViewModelProtocol viewModel;
  final l10n = Localize.instance.l10n;

  RegisterPersonView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      onTap: viewModel.didTapPreviousQuestion,
      title: l10n.registerPersonRegisterTitle,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        if (!didPop) {
          await viewModel.didTapCloseForm();
          
          Navigator.of(context).pop();
        }
      },
          child: AnimatedBuilder(
            animation: viewModel,
            builder: (_, __) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 20),
                  LinearProgressIndicator(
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
                          onChange: viewModel.updateCpf,
                          initialText:
                              l10n.registerPersonPhysicalPersonInputTitle,
                          initialValue: viewModel.cpf,
                          hintText: l10n.registerPersonTypeCpfInputHint,
                          errorText: viewModel.errorTextField,
                          inputFormaters: [MaskFormatters.cpfMask],
                          keyboardType: TextInputType.number,
                        ),
                        DefaultTextFormField(
                          onChange: viewModel.updateZipCode,
                          initialText:
                              l10n.registerPersonTypeZipCodeClientInputTitle,
                          initialValue: viewModel.zipCode,
                          hintText: l10n.registerPersonZipCodeInputHint,
                          errorText: viewModel.errorTextField,
                          inputFormaters: [MaskFormatters.zipCodeMask],
                          keyboardType: TextInputType.number,
                        ),
                        AddressFormView(
                            viewModel: viewModel.addressFormViewModel),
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
                          onChange: viewModel.updateClientName,
                          errorText: viewModel.errorTextField,
                          initialText: l10n.registerPersonNameClientInputTitle,
                          initialValue: viewModel.clientName,
                          hintText: l10n.registerPersonClientNameInputHint,
                        ),
                        _buildEmailForm(),
                        DefaultTextFormField(
                          onChange: viewModel.updatePhoneNumber,
                          errorText: viewModel.errorTextField,
                          initialText: l10n.registerPersonPhoneClientInputTitle,
                          hintText: l10n.registerPersonPhoneNumberInputHint,
                          inputFormaters: [MaskFormatters.phoneNumberMask],
                          keyboardType: TextInputType.number,
                        ),
                      ],
                    ),
                  ),
                  ButtonWidget(
                    onPressed: viewModel.isFinalStep
                        ? viewModel.didTapSubmitForm
                        : viewModel.didTapNextQuestion,
                    text: viewModel.isFinalStep
                        ? l10n.registerPersonFinalizeInputTitle
                        : l10n.registerPersonContinueInputTitle,
                    isLoading: viewModel.isLoading,
                  ),
                  SizedBox(height: Tokens.spacing.s32)
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildEmailForm() {
    if (viewModel.hasSecondaryEmail) return _multipleEmailsForm(l10n);
    return _singleEmailForm(l10n);
  }

  Widget _singleEmailForm(Localization l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DefaultTextFormField(
          onChange: viewModel.updateClientEmail,
          errorText: viewModel.errorTextField,
          initialText: l10n.registerPersonEmailClientInputTitle,
          initialValue: viewModel.clientEmail,
          hintText: l10n.registerPersonEmailInputHint,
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
            onChange: viewModel.updateClientEmail,
            errorText: viewModel.errorTextField,
            initialText: l10n.registerPersonEmailClientInputTitle,
            initialValue: viewModel.clientEmail,
            hintText: l10n.registerPersonEmailInputHint,
            fillSpace: false,
          ),
          DefaultTextFormField(
            onChange: viewModel.updateClientSecondaryEmail,
            errorText: viewModel.secondTextFieldError,
            initialText: '',
            initialValue: viewModel.clientSecondaryEmail,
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
