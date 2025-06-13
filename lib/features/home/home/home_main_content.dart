import 'package:flutter/material.dart';
import '../../../design-system/tokens.dart';
import '../../../design-system/ui/alert/alert.dart';
import '../../../support/utils/constants.dart';
import '../../banking/tax_simulator/tax_simulator_view.dart';
import '../../wallet/wallet/wallet_view_controller.dart';
import 'home_view.dart';
import 'widgets/home_action_section_widget.dart';
import 'widgets/home_card_widget.dart';

class HomeMainContent extends StatefulWidget {
  final HomeViewModelProtocol vm;
  const HomeMainContent({super.key, required this.vm});

  @override
  State<HomeMainContent> createState() => _HomeMainContentState();
}

final items = [
  {
    'title': 'Fechamento mensal',
    'subtitle': 'Acompanhe o fechamento do mês',
    'imageUrl':
        'https://images.pexels.com/photos/5697260/pexels-photo-5697260.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1',
  },
  {
    'title': 'Projeção anual',
    'subtitle': 'Veja a previsão do ano',
    'imageUrl':
        'https://images.pexels.com/photos/4386396/pexels-photo-4386396.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1',
  },
];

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
          HomeActionSection(
            title: 'Descubra mais',
            child: SizedBox(
              height: 146,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                physics: const ClampingScrollPhysics(),
                itemCount: items.length,
                separatorBuilder: (_, __) =>
                    SizedBox(width: Tokens.spacing.s12),
                itemBuilder: (_, index) => SizedBox(
                  width: 353,
                  child: HomeCardWidget(
                    title: items[index]['title']!,
                    subtitle: items[index]['subtitle']!,
                    imageUrl: items[index]['imageUrl']!,
                    onTap: () => {},
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: Tokens.spacing.s80),
        ],
      ),
    );
  }
}
