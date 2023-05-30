import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../../support/components/default_new_scaffold.dart';
import '../../support/components/default_text_form_field.dart';
import '../../support/components/loading_button_placeholder.dart';
import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
import '../../support/utils/constants.dart';
import '../../support/utils/localize.dart';

abstract class RegisterPersonViewModelProtocol with ChangeNotifier {
  PageController get pageController;
  String? get errorTextField;
  String? get cpf;
  double get progress;
  //int get currentStep;
  //int get totalSteps;
  String? get zipCode;
  String? get address;
  String? get addressNumber;
  String? get addressComplement;
  String? get clientName;
  String? get clientEmail;
  bool get isFinalStep;
  bool get isLoading;

  void updateCpf(String cpf);
  void updateZipCode(String zipCode);
  void updateAddress(String address);
  void updateAddressNumber(String addressNumber);
  void updateAddressComplement(String addressComplement);
  void updateClientName(String clientName);
  void updateClientEmail(String clientEmail);
  void updatePhoneNumber(String phoneNumber);
  void didTapNextQuestion();
  void didTapPreviousQuestion();
  void didTapSubmitForm();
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
                          onChange: viewModel.updateCpf,
                          initialText: l10n.registerPersonPhysicalPersonInputTitle,
                          initialValue: viewModel.cpf,
                          hintText: l10n.registerPersonTypeCpfInputHint,
                          errorText: viewModel.errorTextField,
                          inputFormaters: [
                            MaskTextInputFormatter(
                              mask: Constants.cpfMask,
                              filter: {'0': RegExp(r'[0-9]')},
                            ),
                          ],
                        ),
                        DefaultTextFormField(
                            onChange: viewModel.updateZipCode,
                            initialText: l10n.registerPersonTypeZipCodeClientInputTitle,
                            initialValue: viewModel.zipCode,
                            hintText: l10n.registerPersonZipCodeInputHint,
                            errorText: viewModel.errorTextField,
                            inputFormaters: [
                              MaskTextInputFormatter(mask: Constants.zipCodeMask, filter: {
                                '0': RegExp(r'[0-9]'),
                              }),
                            ]),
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
                          onChange: viewModel.updateClientName,
                          errorText: viewModel.errorTextField,
                          initialText: l10n.registerPersonNameClientInputTitle,
                          initialValue: viewModel.clientName,
                          hintText: l10n.registerPersonClientNameInputHint,
                        ),
                        DefaultTextFormField(
                          onChange: viewModel.updateClientEmail,
                          errorText: viewModel.errorTextField,
                          initialText: l10n.registerPersonEmailClientInputTitle,
                          initialValue: viewModel.clientEmail,
                          hintText: l10n.registerPersonEmailInputHint,
                        ),
                        DefaultTextFormField(
                          onChange: viewModel.updatePhoneNumber,
                          errorText: viewModel.errorTextField,
                          initialText: l10n.registerPersonPhoneClientIputTitle,
                          hintText: l10n.registerPersonPhoneNumberInputHint,
                          inputFormaters: [
                            MaskTextInputFormatter(
                              mask: Constants.phoneNumberMask,
                              filter: {'0': RegExp(r'[0-9]')},
                            )
                          ],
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
    return Text(
      (viewModel.isFinalStep ? l10n.registerPersonFinalizeInputTitle : l10n.registerPersonContinueInputTitle),
      style: AppFonts.golosTextMedium(16, AppColors.white),
    );
  }
}
