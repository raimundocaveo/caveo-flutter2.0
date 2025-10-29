import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../../../design-system/tokens.dart';
import '../../../../../../../design-system/ui/button.dart';
import '../../../../../../../design-system/ui/checkbox/checkbox.dart';
import '../../../../../../../shared/services/event_analytics/mixpanel_event_analytics.dart';
import '../../../../../../../support/utils/event_trigger.dart';
import '../../../domain/models/legal_person.dart';
import '../../view_models/legal_resume_viewmodel.dart';
import '../widgets/legal_resume_edit_scaffold_widget.dart';

class SelectVirtualAddressConfirmationScreen extends StatefulWidget {
  const SelectVirtualAddressConfirmationScreen({super.key});

  @override
  State<SelectVirtualAddressConfirmationScreen> createState() =>
      _SelectVirtualAddressConfirmationScreenState();
}

class _SelectVirtualAddressConfirmationScreenState
    extends State<SelectVirtualAddressConfirmationScreen> {
  bool hasSelectedTerms = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<LegalResumeViewModel>();

    return LegalResumeEditScaffoldWidget(
      title: 'Condições da assinatura do Endereço Virtual Caveo',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            decoration: BoxDecoration(
              color: Tokens.colors.lightBackground.s500,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildConditionItem(
                  count: '1',
                  text: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Garantia de preço baixo e sem sustos\n',
                          style: Tokens.typography.paragraph01Medium.copyWith(
                            color: Tokens.colors.neutral.s900,
                          ),
                        ),
                        TextSpan(
                          text: 'Clientes Caveo têm ',
                          style: Tokens.typography.paragraph01Regular.copyWith(
                            color: Tokens.colors.neutral.s900,
                          ),
                        ),
                        TextSpan(
                          text: '1 ano grátis ',
                          style: Tokens.typography.paragraph01Medium.copyWith(
                            color: Tokens.colors.brandGreen.s600,
                          ),
                        ),
                        TextSpan(
                          text:
                              'e condições especiais para contratar o endereço virtual. Assim que contratar, você receberá um e-mail confirmando as suas condições promocionais. ',
                          style: Tokens.typography.paragraph01Regular.copyWith(
                            color: Tokens.colors.neutral.s900,
                          ),
                        ),
                        TextSpan(
                          text: 'R\$73,00/mês ',
                          style: Tokens.typography.paragraph01Medium.copyWith(
                            color: Tokens.colors.neutral.s900,
                          ),
                        ),
                        TextSpan(
                          text: 'após período de 1 ano.',
                          style: Tokens.typography.paragraph01Regular.copyWith(
                            color: Tokens.colors.neutral.s900,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Divider(
                  color: Tokens.colors.neutral.s100,
                  thickness: 1,
                  indent: 36,
                  height: 32,
                ),
                _buildConditionItem(
                  count: '2',
                  text: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Assinatura rápida e sem burocracia\n',
                          style: Tokens.typography.paragraph01Medium.copyWith(
                            color: Tokens.colors.neutral.s900,
                          ),
                        ),
                        TextSpan(
                          text: 'Depois da sua empresa aberta, '
                              'uma via do contrato será assinada com o seu certificado digital pela Caveo, '
                              'conforme previsão contratual. Você nem precisa se preocupar!',
                          style: Tokens.typography.paragraph01Regular.copyWith(
                            color: Tokens.colors.neutral.s900,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Divider(
                  color: Tokens.colors.neutral.s100,
                  thickness: 1,
                  indent: 36,
                  height: 32,
                ),
                _buildConditionItem(
                  count: '3',
                  text: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Contratação apenas com um clique\n',
                          style: Tokens.typography.paragraph01Medium.copyWith(
                            color: Tokens.colors.neutral.s900,
                          ),
                        ),
                        TextSpan(
                          text: 'É só marcar o aceite no contrato e pronto, a '
                              'contratação será realizada e com validade para '
                              'todos os fins.',
                          style: Tokens.typography.paragraph01Regular.copyWith(
                            color: Tokens.colors.neutral.s900,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Divider(
                  color: Tokens.colors.neutral.s100,
                  thickness: 1,
                  height: 32,
                ),
                Center(
                  child: ListenableBuilder(
                      listenable: viewModel.getVirtualOfficeContractCommand,
                      builder: (context, snapshot) {
                        return InkWell(
                          onTap: () {
                            viewModel.getVirtualOfficeContractCommand.execute();
                          },
                          child: Text(
                            'Ver detalhes das condições',
                            style: Tokens.typography.paragraph01Medium.copyWith(
                              color: Tokens.colors.brandGreen.s600,
                            ),
                          ),
                        );
                      }),
                )
              ],
            ),
          ),
          const SizedBox(height: 8),
          CheckboxWidget(
            text: 'Declaro estar de acordo com as condições '
                'para contratação do Endereço Virtual Caveo.',
            isChecked: hasSelectedTerms,
            onChanged: (value) {
              setState(() {
                hasSelectedTerms = value ?? false;
              });

              viewModel.updateHasAcceptedVirtualAddressCaveo(value ?? false);
            },
          ),
          const SizedBox(height: 144)
        ],
      ),
      footer: ButtonWidget(
        text: 'Confirmar',
        onPressed: () async {
          await MixPanelEventAnalytics()
              .trackEvent(Event.clicou_confirmar_condicao_ev.name);

          if(!context.mounted) return;

          viewModel
              .updateEnterpriseAddressType(EnterpriseAddressType.virtualCaveo);

          // pop until the LegalResumeScreen
          Navigator.popUntil(
            context,
            (route) =>
                route.settings.name == '/onboarding/legal_person/legal_resume',
          );
        },
        isDisabled: !hasSelectedTerms,
      ),
    );
  }

  Widget _buildConditionItem({
    required String count,
    required Widget text,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 24,
          height: 24,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: Tokens.colors.brand.s800,
            ),
          ),
          child: Text(
            count,
            style: Tokens.typography.paragraph01Medium.copyWith(
              color: Tokens.colors.brand.s800,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: text,
        )
      ],
    );
  }
}
