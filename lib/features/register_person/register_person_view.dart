import 'package:flutter/material.dart';

import '../../support/components/default_new_scaffold.dart';
import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
import 'text_field_component.dart';

abstract class RegisterPersonViewModelProtocol with ChangeNotifier {
  PageController get pageController;
  String? get errorTextField;
  String? get address;
  bool get isFinalStep;

  void updateCpf(String cpf);
  void updateCep(String cep);
  void updateAddress(String address);
  void updateAddressNumber(String addressNumber);
  void updateAddressComplement(String addressComplement);
  void updateClientName(String clientName);
  void updateClientEmail(String clientEmail);
  void updatePhoneNumber(String phoneNumber);
  void didTapNextQuestion();
  void didTapPreviousQuestion();
  void didTapSubmitForm();
}

class RegisterPersonView extends StatelessWidget {
  final RegisterPersonViewModelProtocol viewModel;
  const RegisterPersonView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      onTap: viewModel.didTapPreviousQuestion,
      title: 'Cadastro',
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: AnimatedBuilder(
            animation: viewModel,
            builder: (_, __) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 20),
                  const LinearProgressIndicator(
                    value: 0.1,
                    color: AppColors.green,
                  ),
                  Expanded(
                    child: PageView(
                      controller: viewModel.pageController,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        TextFieldComponent(
                          onChange: viewModel.updateCpf,
                          initialText: 'Cadastre seu cliente pessoa física',
                          hintText: 'Digite o CPF',
                          errorText: viewModel.errorTextField,
                        ),
                        TextFieldComponent(
                            onChange: viewModel.updateCep,
                            initialText: 'Digite o Cep do cliente',
                            hintText: 'CEP',
                            errorText: viewModel.errorTextField),
                        TextFieldComponent(
                          onChange: viewModel.updateAddress,
                          errorText: viewModel.errorTextField,
                          initialValue: viewModel.address,
                          initialText: 'Complete os dados do endereço',
                          hintText: 'Endereço',
                        ),
                        TextFieldComponent(
                          onChange: viewModel.updateAddressNumber,
                          errorText: viewModel.errorTextField,
                          initialText: 'Digite o Número',
                          hintText: 'Número',
                        ),
                        TextFieldComponent(
                          onChange: viewModel.updateAddressComplement,
                          initialText: 'Digite o complemento(Opcional)',
                          hintText: 'Complemento',
                        ),
                        TextFieldComponent(
                          onChange: viewModel.updateClientName,
                          errorText: viewModel.errorTextField,
                          initialText: 'Qual o nome do cliente?',
                          hintText: 'Nome',
                        ),
                        TextFieldComponent(
                          onChange: viewModel.updateClientEmail,
                          errorText: viewModel.errorTextField,
                          initialText: 'Qual o email do cliente?',
                          hintText: 'Email',
                        ),
                        TextFieldComponent(
                          onChange: viewModel.updatePhoneNumber,
                          errorText: viewModel.errorTextField,
                          initialText: 'Qual o telefone do Cliente?',
                          hintText: 'Telefone',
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
                    child: Text((viewModel.isFinalStep ? 'Finalizar' : 'Continuar'),
                        style: AppFonts.golosTextMedium(16, AppColors.white)),
                  ),
                  const SizedBox(height: 20)
                ],
              );
            }),
      ),
    );
  }
}
