import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../design-system/tokens.dart';
import '../../../design-system/ui/button.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/extensions/router_page_up_transition_extension.dart';
import '../../loading_state/ui/widgets/loading_screen.dart';
import '../viewmodel/automatic_transfer_viewmodel.dart';

class AutomaticTransferDeactivateScreen extends StatefulWidget {
  const AutomaticTransferDeactivateScreen({super.key});

  @override
  State<AutomaticTransferDeactivateScreen> createState() =>
      _AutomaticTransferDeactivateScreenState();
}

class _AutomaticTransferDeactivateScreenState
    extends State<AutomaticTransferDeactivateScreen> {
  late AutomaticTransferViewModel viewModel;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      viewModel = context.read<AutomaticTransferViewModel>();
      viewModel.invoicesToReceiveCommand.execute();
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<AutomaticTransferViewModel>();
    return DefaultNewScaffold(
      title: 'Transferências',
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(Tokens.spacing.s20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Você está desativando a transferência automática',
                style: Tokens.typography.heading01Medium.copyWith(
                  color: Tokens.colors.neutralDark.s600,
                ),
              ),
              SizedBox(height: Tokens.spacing.s8),
              Text(
                'Sem a funcionalidade ativa, você vai precisar fazer as transferências para a sua conta pessoal manualmente. Saiba quais são seus recebimentos previstos.',
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.neutralDark.s500,
                ),
              ),
              SizedBox(height: Tokens.spacing.s20),
              Container(
                decoration: BoxDecoration(
                  color: Tokens.colors.lightBackground.s500,
                  borderRadius: BorderRadius.circular(Tokens.spacing.s16),
                ),
                padding: EdgeInsets.all(Tokens.spacing.s16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Próximos valores a receber',
                      style: Tokens.typography.paragraph02Regular.copyWith(
                        color: Tokens.colors.neutralDark.s600,
                      ),
                    ),
                    SizedBox(height: Tokens.spacing.s16),
                    AnimatedBuilder(
                      animation: viewModel.invoicesToReceiveCommand,
                      builder: (context, _) {
                        if (viewModel.invoicesToReceiveCommand.isRunning) {
                          return const Skeletonizer(
                            child: InvoiceDetailsWidget(
                              payerName: 'Loading',
                              expectedDate: 'Loading',
                              total: 'Loading',
                            ),
                          );
                        }

                        return ListView.separated(
                          padding: EdgeInsets.zero,
                          separatorBuilder: (context, index) => Divider(
                            color: Tokens.colors.lightBackground.s600,
                            height: 1,
                            thickness: 1,
                          ),
                          itemCount: viewModel.invoicesToReceive.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            return InvoiceDetailsWidget(
                              payerName:
                                  viewModel.invoicesToReceive[index].payer.name,
                              expectedDate: viewModel
                                  .invoicesToReceive[index].expectedDate,
                              total: viewModel.invoicesToReceive[index].total,
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
      bottomSheet: Container(
        padding: EdgeInsets.symmetric(
          horizontal: Tokens.spacing.s20,
          vertical: Tokens.spacing.s24,
        ),
        decoration: BoxDecoration(
          color: Tokens.colors.neutralLight.s100,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(Tokens.spacing.s16),
            topRight: Radius.circular(Tokens.spacing.s16),
          ),
        ),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          ButtonWidget(
            text: 'Desativar transferência automática',
            onPressed: () {
              viewModel.automaticTransferCommand.execute(
                false,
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
                          Navigator.of(context).pushNamedAndRemoveUntil(
                            '/transfer-request-amount',
                            (route) =>
                                route.settings.name ==
                                '/transfer-request-amount',
                          );
                        },
                        onSuccessTitle: 'Desativado com sucesso!',
                        onSuccessDescription:
                            'A transferência automática foi desativada com sucesso.',
                        onErrorTitle:
                            'Erro ao desativar transferência automática',
                        onErrorDescription:
                            'Ocorreu um erro ao desativar a transferência automática.',
                      );
                    },
                  ),
                ),
              );
            },
          ),
          SizedBox(height: Tokens.spacing.s12),
          ButtonWidget(
            text: 'Quero manter e simplificar as finanças',
            isFill: false,
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ]),
      ),
    );
  }
}

class InvoiceDetailsWidget extends StatelessWidget {
  final String payerName;
  final String expectedDate;
  final String total;
  const InvoiceDetailsWidget({
    super.key,
    required this.payerName,
    required this.expectedDate,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.zero,
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(
          payerName,
          style: Tokens.typography.paragraph01Bold.copyWith(
            color: Tokens.colors.neutralDark.s600,
          ),
        ),
        subtitle: Text(
          'Nota fiscal em $expectedDate',
          style: Tokens.typography.paragraph01Regular.copyWith(
            color: Tokens.colors.neutralDark.s500,
          ),
        ),
        trailing: Text(
          total,
          style: Tokens.typography.paragraph01Bold.copyWith(
            color: Tokens.colors.neutralDark.s600,
          ),
        ),
      ),
    );
  }
}
