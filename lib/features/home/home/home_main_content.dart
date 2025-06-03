import 'package:flutter/material.dart';
import '../../../design-system/tokens.dart';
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
    final pixLabel = widget.vm.hasPixKey ? 'Fazer PIX' : 'Cadastrar Pix';
    final statementLabel =
        widget.vm.userHasBankingAccount ? 'Ver Extrato' : 'Abrir conta PJ';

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
                label: 'Emitir Nota fiscal',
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
                label: 'Pagar Tributos',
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
          )
        ],
      ),
    );
  }
}
