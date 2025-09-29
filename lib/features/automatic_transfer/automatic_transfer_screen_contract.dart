import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../design-system/tokens.dart';
import '../../design-system/ui/button.dart';
import '../../support/components/default_new_scaffold.dart';
import '../../support/extensions/router_page_up_transition_extension.dart';
import '../banking/banking_factory.dart';
import '../banking/transfer_request/transfer_request_amount/transfer_request_amount_view.dart';
import '../loading_state/ui/widgets/loading_screen.dart';
import 'viewmodel/automatic_transfer_viewmodel.dart';

class AutomaticTransferScreenContract extends StatefulWidget {
  const AutomaticTransferScreenContract({super.key});

  @override
  State<AutomaticTransferScreenContract> createState() =>
      _AutomaticTransferScreenContractState();
}

class Items {
  final String title;
  final String description;

  Items({required this.title, required this.description});
}

class _AutomaticTransferScreenContractState
    extends State<AutomaticTransferScreenContract> {
  final List<Items> items = [
    Items(
      title: 'Reserva para tributos',
      description:
          'Você não precisa fazer cálculos. Reservamos o valor ideal para pagamento dos seus tributos.',
    ),
    Items(
      title: 'Valores não ficam bloqueados',
      description:
          'O controle é seu! Você sempre pode transferir o valor que reservamos.',
    ),
    Items(
      title: 'Transferências apenas para conta pessoal',
      description:
          'Somente fazemos transferências para sua conta pessoal pessoa física cadastrada.',
    ),
    Items(
      title: 'Limite diário de transferência',
      description:
          'O limite diário de transferências é de R\$ 30.000,00. Caso receba valores maior que esse, transferimos o restante no dia seguinte.',
    ),
  ];

  late final AutomaticTransferViewModel viewModel;
  late final TransferRequestAmountViewModelProtocol
      transferRequestAmountViewModel;

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<AutomaticTransferViewModel>();
    return DefaultNewScaffold(
      title: '',
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(Tokens.spacing.s20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'O que você precisa saber sobre a transferência automática',
                style: Tokens.typography.heading01Medium.copyWith(
                  color: Tokens.colors.neutralDark.s600,
                ),
              ),
              SizedBox(height: Tokens.spacing.s16),
              Container(
                padding: EdgeInsets.all(Tokens.spacing.s16),
                decoration: BoxDecoration(
                  color: Tokens.colors.lightBackground.s500,
                  borderRadius: BorderRadius.circular(Tokens.spacing.s16),
                ),
                child: Column(
                  children: [
                    for (int i = 0; i < items.length; i++) ...[
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: EdgeInsets.only(right: Tokens.spacing.s16),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: Tokens.spacing.s8,
                              ),
                              decoration: BoxDecoration(
                                color: Tokens.colors.lightBackground.s200,
                                borderRadius:
                                    BorderRadius.circular(Tokens.spacing.s4),
                                border: Border.all(
                                  color: Tokens.colors.brand.s700,
                                ),
                              ),
                              child: Text(
                                '${i + 1}',
                                style: Tokens.typography.paragraph01Medium
                                    .copyWith(
                                  color: Tokens.colors.brand.s700,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  items[i].title,
                                  style: Tokens.typography.paragraph01Medium
                                      .copyWith(
                                    color: Tokens.colors.neutralDark.s600,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: Tokens.spacing.s4),
                                Text(
                                  items[i].description,
                                  style: Tokens.typography.paragraph02Medium
                                      .copyWith(
                                    color: Tokens.colors.neutralDark.s600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      if (i != items.length - 1) ...[
                        SizedBox(height: Tokens.spacing.s16),
                        Divider(color: Tokens.colors.neutral.s200),
                        SizedBox(height: Tokens.spacing.s16),
                      ],
                    ],
                    SizedBox(height: Tokens.spacing.s16),
                    Divider(color: Tokens.colors.neutral.s200),
                    SizedBox(height: Tokens.spacing.s16),
                    Center(
                      child: TextButton(
                        onPressed: () {},
                        child: Text(
                          'Ver detalhes das condições',
                          style: Tokens.typography.paragraph01Medium.copyWith(
                            color: Tokens.colors.brandGreen.s600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: Tokens.spacing.s24),
              AnimatedBuilder(
                animation: viewModel.automaticTransferCommand,
                builder: (context, snapshot) {
                  return ButtonWidget(
                    isLoading: viewModel.automaticTransferCommand.isRunning,
                    isDisabled: viewModel.automaticTransferCommand.isRunning,
                    text: 'Ativar e simplificar minhas finanças',
                    onPressed: () {
                      viewModel.automaticTransferCommand.execute(
                        true,
                      );

                      Navigator.of(context).push(
                        context.createPageUpTransition(
                          AnimatedBuilder(
                            animation: viewModel.automaticTransferCommand,
                            builder: (context, child) {
                              return LoadingScreen(
                                listenable: viewModel.automaticTransferCommand,
                                command: viewModel.automaticTransferCommand,
                                onCallback: () {
                                  viewModel.isEnabledAutomaticTransfer = true;
                                  Navigator.of(context).popUntil(
                                    ModalRoute.withName(
                                      BankingFactory.transferRequestAmountRoute,
                                    ),
                                  );
                                },
                                onSuccessTitle:
                                    'Transferência realizada com sucesso',
                                onSuccessDescription:
                                    'O valor foi transferido com sucesso.',
                                onErrorTitle: 'Erro ao realizar transferência',
                                onErrorDescription:
                                    'Ocorreu um erro ao realizar a transferência.',
                              );
                            },
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
              SizedBox(height: Tokens.spacing.s24),
              ButtonWidget(
                text: 'Não desta vez',
                variant: ButtonVariant.ghost,
                onPressed: () {
                  viewModel.isEnabledAutomaticTransfer = false;
                  Navigator.pop(context);
                },
              ),
              SizedBox(height: Tokens.spacing.s80),
            ],
          ),
        ),
      ),
    );
  }
}
