import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../design-system/ui/text_input/underline_text_input.dart';
import '../../../../../support/components/scrollable_scaffold.dart';
import '../../../../../support/extensions/router_page_up_transition_extension.dart';
import '../../../../../support/extensions/string_validations.dart';
import '../../../../../support/utils/app_routes.dart';
import '../../../../loading_state/ui/widgets/loading_screen.dart';
import '../../view_model/business_payer_viewmodel.dart';
import '../../view_model/create_payer_viewmodel.dart';

class BusinessPayerEmailScreen extends StatefulWidget {
  const BusinessPayerEmailScreen({super.key});

  @override
  State<BusinessPayerEmailScreen> createState() =>
      _BusinessPayerEmailScreenState();
}

class _BusinessPayerEmailScreenState extends State<BusinessPayerEmailScreen> {
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<CreatePayerViewModel>();
    return ScrollableScaffold(
      title: 'Cadastro de cliente PJ',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Cadastre o e-mail do setor financeiro do cliente para o qual iremos enviar a nota fiscal',
            style: Tokens.typography.heading02Medium.copyWith(
              color: Tokens.colors.neutralDark.s700,
            ),
          ),
          SizedBox(height: Tokens.spacing.s16),
          UnderlineTextInput(
            autocorrect: false,
            hintText: 'cliente@gmail.com',
            keyboardType: TextInputType.emailAddress,
            onChanged: vm.setPayerEmail,
          ),
          SizedBox(height: Tokens.spacing.s4),
          Text(
            'Assim que sua nota fiscal é emitida, enviamos para seu e-mail e também para o e-mail do financeiro do cliente.',
            style: Tokens.typography.paragraph02Regular.copyWith(
              color: Tokens.colors.neutral.s600,
            ),
          ),
        ],
      ),
      floatingActionButton: AnimatedBuilder(
          animation: vm.createPayerCommand,
          builder: (context, snapshot) {
            return ButtonWidget(
              text: 'Finalizar cadastro',
              isDisabled: !vm.email.isEmail,
              isLoading: vm.createPayerCommand.value.isRunning,
              onPressed: () {
                vm.createPayerCommand.execute(
                  timeout: const Duration(seconds: 10),
                );
                Navigator.of(context, rootNavigator: true).push(
                  context.createPageUpTransition(
                    LoadingScreen(
                      listenable: vm.createPayerCommand,
                      command: vm.createPayerCommand,
                      onCallback: () {
                        context.pop();
                        Future.microtask(() {
                          if (!context.mounted) return;
                          context
                              .read<BusinessPayerViewModel>()
                              .pagingController
                              .refresh();
                        });
                        Navigator.pushNamed(
                          context,
                          AppRoutes.businessPayerFeedback,
                        );
                      },
                      onErrorTitle: 'Erro no cadastro',
                      onErrorDescription:
                          'Não conseguimos fazer o cadastro do cliente, entre em contato com atendimento para resolvermos.',
                      onSuccessTitle: 'Cliente cadastrado com sucesso!',
                      onSuccessDescription:
                          'Seu cliente foi cadastrado com sucesso.',
                    ),
                  ),
                );
              },
            );
          }),
    );
  }
}
