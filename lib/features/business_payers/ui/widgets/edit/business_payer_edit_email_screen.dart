import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../design-system/ui/text_input/outline_text_input.dart';
import '../../../../../support/components/default_new_scaffold.dart';
import '../../../../../support/extensions/router_page_up_transition_extension.dart';
import '../../../../../support/extensions/string_validations.dart';
import '../../../../../support/utils/accounting_app_routes.dart';
import '../../../../loading_state/ui/widgets/loading_screen.dart';
import '../../view_model/business_payer_edit_email_viewmodel.dart';
import '../../view_model/business_payer_viewmodel.dart';

class BusinessPayerEditEmailScreen extends StatefulWidget {
  const BusinessPayerEditEmailScreen({super.key});

  @override
  State<BusinessPayerEditEmailScreen> createState() =>
      _BusinessPayerEditEmailScreenState();
}

class _BusinessPayerEditEmailScreenState
    extends State<BusinessPayerEditEmailScreen> {
  final TextEditingController emailController = TextEditingController();
  final FocusNode emailFocusNode = FocusNode();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late BusinessPayerViewModel payerViewModel;
  late BusinessPayerEditEmailViewModel editViewModel;

  @override
  void initState() {
    super.initState();
    payerViewModel = context.read<BusinessPayerViewModel>();
    emailController.text = payerViewModel.payerAPIModel?.email ?? '';
    editViewModel = context.read<BusinessPayerEditEmailViewModel>();
  }

  @override
  void dispose() {
    emailController.dispose();
    emailFocusNode.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<BusinessPayerEditEmailViewModel>();
    final payerViewModel = context.watch<BusinessPayerViewModel>();

    return DefaultNewScaffold(
      title: 'Editar cliente',
      floatingActionButton: AnimatedBuilder(
          animation: viewModel.updatePayerCommand,
          builder: (context, snapshot) {
            return ButtonWidget(
              text: 'Salvar',
              isLoading: viewModel.updatePayerCommand.isRunning,
              onPressed: () {
                final validator = formKey.currentState?.validate() ?? false;
                if (!validator) {
                  return;
                }

                viewModel.updatePayerCommand.execute(
                  payerViewModel.payerAPIModel!.id.toString(),
                  emailController.text,
                  timeout: const Duration(seconds: 10),
                );

                Navigator.of(context).push(
                  context.createPageUpTransition(
                    AnimatedBuilder(
                      animation: viewModel.updatePayerCommand,
                      builder: (context, snapshot) {
                        return LoadingScreen(
                          listenable: viewModel.updatePayerCommand,
                          command: viewModel.updatePayerCommand,
                          onCallback: () {
                            payerViewModel.getBusinessPayerDetailCommand
                                .execute(
                              payerViewModel.payerAPIModel!.id.toString(),
                            );

                            Navigator.of(context).popUntil(
                              (route) =>
                                  route.settings.name ==
                                  AccountingAppRoutes.updateBusinessPayer,
                            );
                          },
                          onErrorTitle: 'Erro ao editar cliente',
                          onErrorDescription:
                              'Não foi possível editar o cliente. Tente novamente mais tarde.',
                          onSuccessTitle: 'Cliente editado com sucesso!',
                          onSuccessDescription:
                              'As informações do cliente foram atualizadas com sucesso.',
                        );
                      },
                    ),
                  ),
                );
              },
            );
          }),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(Tokens.spacing.s16),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Troque o email abaixo',
                    style: Tokens.typography.heading02Medium.copyWith(
                      color: Tokens.colors.neutralDark.s600,
                    ),
                  ),
                  SizedBox(height: Tokens.spacing.s8),
                  OutlineTextInput(
                    controller: emailController,
                    focusNode: emailFocusNode,
                    hintText: 'Digite o novo email',
                    validator: (value) {
                      if (value == null || !value.isEmail) {
                        return 'Por favor, insira um email válido.';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: Tokens.spacing.s8),
                  Text(
                    'Assim que sua nota fiscal é emitida, enviamos para seu e-mail e também para o e-mail do financeiro do cliente.',
                    style: Tokens.typography.paragraph02Regular.copyWith(
                      color: Tokens.colors.neutralDark.s600,
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
