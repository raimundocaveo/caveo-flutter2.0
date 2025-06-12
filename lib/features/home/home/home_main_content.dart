import 'package:flutter/material.dart';
import '../../../design-system/tokens.dart';
import '../../../design-system/ui/alert/alert.dart';
import '../../../design-system/ui/button.dart';
import '../../../support/utils/constants.dart';
import '../../banking/tax_simulator/tax_simulator_view.dart';
import '../../wallet/wallet/wallet_view_controller.dart';
import 'home_view.dart';
import 'widgets/home_action_section_widget.dart';

class HomeMainContent extends StatefulWidget {
  final HomeViewModelProtocol vm;
  const HomeMainContent({super.key, required this.vm});

  @override
  State<HomeMainContent> createState() => _HomeMainContentState();
}

class _HomeMainContentState extends State<HomeMainContent> {
  @override
  Widget build(BuildContext context) {
    final pixLabel = widget.vm.hasPixKey ? 'Fazer Pix' : 'Cadastrar Pix';
    final statementLabel =
        widget.vm.userHasBankingAccount ? 'Ver extrato' : 'Abrir conta PJ';

    return Container(
      decoration: BoxDecoration(
        color: Tokens.colors.neutral.s50,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HomeActionSection(
            title: 'Para o seu dia a dia',
            actions: [
              HomeActionData(
                label: 'Emitir nota fiscal',
                iconAssetPath: Constants.invoiceIcon,
                onPressed: widget.vm.didTapInvoices,
              ),
              HomeActionData(
                label: pixLabel,
                iconAssetPath: Constants.pixIcon,
                onPressed: widget.vm.didTapTransfers,
                isVisible: widget.vm.userHasBankingAccount,
              ),
              HomeActionData(
                label: 'Pagar tributos',
                iconAssetPath: Constants.payTaxesIcon,
                onPressed: widget.vm.didTapTaxes,
              ),
              HomeActionData(
                label: 'Agenda de plantões',
                iconAssetPath: Constants.servicesIcon,
                onPressed: widget.vm.didTapServices,
              ),
            ],
          ),
          Divider(
            color: Tokens.colors.neutral.s200,
            thickness: 1,
          ),
          HomeActionSection(
            title: 'Ferramentas de apoio',
            actions: [
              HomeActionData(
                label: 'Meus documentos',
                iconAssetPath: Constants.documentsIcon,
                onPressed: () {
                  Navigator.pushNamed(context, WalletViewController.route,
                      arguments: widget.vm.enterpriseId);
                },
              ),
              HomeActionData(
                label: 'Simulador de tributos',
                iconAssetPath: Constants.simulatorIcon,
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const TaxSimulatorPage()),
                ),
              ),
              HomeActionData(
                label: 'Ver relatórios',
                iconAssetPath: Constants.reportsIcon,
                onPressed: widget.vm.didTapMonthlyReport,
              ),
              HomeActionData(
                label: statementLabel,
                iconAssetPath: Constants.statementsIcon,
                onPressed: widget.vm.didTapStatements,
                isVisible: widget.vm.userHasBankingAccount,
              ),
            ],
          ),
          SizedBox(
            height: 146,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 16),
              physics: const ClampingScrollPhysics(),
              itemCount: 1,
              separatorBuilder: (_, __) => SizedBox(width: Tokens.spacing.s12),
              itemBuilder: (_, __) => SizedBox(
                width: 353,
                child: Card(
                  color: Tokens.colors.lightBackground.s500,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: Tokens.spacing.s20,
                      horizontal: Tokens.spacing.s16,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Conheca',
                              style:
                                  Tokens.typography.paragraph01Medium.copyWith(
                                color: Tokens.colors.neutralDark.s600,
                              ),
                            ),
                            SizedBox(height: Tokens.spacing.s8),
                            Text(
                              'Loremm fdskalf',
                              style:
                                  Tokens.typography.paragraph02Medium.copyWith(
                                color: Tokens.colors.neutralDark.s400,
                              ),
                            ),
                          ],
                        ),
                        InkWell(
                          onTap: () => {},
                          child: Row(
                            children: [
                              Text(
                                'Saiba mais',
                                style: Tokens.typography.paragraph02Medium
                                    .copyWith(
                                  color: Tokens.colors.neutralDark.s500,
                                ),
                              ),
                              SizedBox(width: Tokens.spacing.s8),
                              Icon(
                                Icons.arrow_forward_ios,
                                size: 16,
                                color: Tokens.colors.neutralDark.s500,
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: Tokens.spacing.s32),
        ],
      ),
    );
  }
}
