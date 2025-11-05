import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../support/components/default_new_scaffold.dart';
import '../../../../../support/extensions/router_page_up_transition_extension.dart';
import '../../../../../support/utils/app_routes.dart';
import '../../../../loading_state/ui/widgets/loading_screen.dart';
import '../../view_model/create_natural_person_payer_viewmodel.dart';
import '../../view_model/natural_person_payer_viewmodel.dart';
import 'natural_person_payer_resume_item.dart';

class PersonalPayerResumeScreen extends StatefulWidget {
  const PersonalPayerResumeScreen({super.key});

  @override
  State<PersonalPayerResumeScreen> createState() =>
      _PersonalPayerResumeScreenState();
}

class _PersonalPayerResumeScreenState extends State<PersonalPayerResumeScreen> {
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<CreateNaturalPersonPayerViewModel>();
    return DefaultNewScaffold(
      autoResize: false,
      title: 'Cadastro de cliente',
      body: Padding(
        padding: EdgeInsets.all(Tokens.spacing.s20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Confirme os dados do cliente cadastrado',
              style: Tokens.typography.heading02Medium.copyWith(
                color: Tokens.colors.neutralDark.s700,
              ),
            ),
            SizedBox(height: Tokens.spacing.s16),
            NaturalPersonPayerResumeItem(
              icon: Icons.person,
              title: vm.formEntity.name,
              subtitle: vm.formEntity.taxId.formattedValue,
            ),
            SizedBox(height: Tokens.spacing.s8),
            Divider(
              color: Tokens.colors.lightBackground.s500,
              thickness: 1,
            ),
            SizedBox(height: Tokens.spacing.s8),
            NaturalPersonPayerResumeItem(
              icon: Icons.map_outlined,
              title: 'Endereço',
              subtitle: vm.formEntity.formattedAddress(),
            )
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: EdgeInsets.all(Tokens.spacing.s20),
        child: ButtonWidget(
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
                          .read<PersonalPayerViewModel>()
                          .pagingController
                          .refresh();
                    });
                    Navigator.pushNamed(
                      context,
                      AppRoutes.naturalPersonPayerFeedback,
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
          text: 'Confirmar',
        ),
      ),
    );
  }
}
