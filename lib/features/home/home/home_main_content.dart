import 'package:flutter/material.dart';
import '../../../design-system/tokens.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/remote_config/remote_config_provider.dart';
import '../../../support/remote_config/remote_config_values.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/svg_viewer.dart';
import '../../banking/tax_simulator/tax_simulator_view.dart';
import '../../menu/registration_steps/models/step_registration.dart';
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

class HomeItems {
  final String title;
  final String subtitle;
  final String imageUrl;
  final String link;
  HomeItems({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.link,
  });
}

final List<HomeItems> items = [
  HomeItems(
    title: 'Indique e ganhe!',
    subtitle: 'Na Caveo sua indicação se transforma em benefícios exclusivos.',
    imageUrl: Constants.icAmandaPath,
    link: 'https://caveo.ac-page.com/landing-mgm-app?test=true',
  ),
  HomeItems(
    title: 'Comunidade Caveo',
    subtitle:
        'Acesse sua plataforma de conteúdo exclusiva para clientes Caveo.',
    imageUrl: Constants.icCaveoCommunity,
    link: 'https://caveo.themembers.com.br',
  )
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
                onPressed: () {
                  Navigator.pushNamed(context, 'invoice');
                },
              ),
              HomeActionData(
                label: pixLabel,
                iconAssetPath: Constants.pixIcon,
                onPressed: widget.vm.didTapTransfers,
                isVisible: widget.vm.userHasActiveBankingAccount,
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
              HomeActionData(
                  label: 'Ver relatórios',
                  iconAssetPath: Constants.reportsIcon,
                  onPressed: widget.vm.didTapMonthlyReport,
                  isVisible: !widget.vm.userHasActiveBankingAccount),
            ],
          ),
          Divider(
            color: Tokens.colors.neutral.s200,
            thickness: 1,
          ),
          Visibility(
            visible: widget.vm.userHasActiveBankingAccount,
            child: HomeActionSection(
              title: 'Ferramentas de apoio',
              child: Column(
                children: [
                  Column(
                    children: [
                      _ExpandedButton(
                        title: 'Meus documentos',
                        icon: Constants.documentsIcon,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            WalletViewController.route,
                            arguments: widget.vm.enterpriseId,
                          );
                        },
                      ),
                    ],
                  ),
                  if (widget.vm.isNationalSimpleOptant())
                    _ExpandedButton(
                      title: 'Simulador de tributos',
                      icon: Constants.simulatorIcon,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                            builder: (_) => const TaxSimulatorPage()),
                      ),
                    ),
                  _ExpandedButton(
                    title: 'Ver relatórios',
                    icon: Constants.reportsIcon,
                    onTap: widget.vm.didTapMonthlyReport,
                  ),
                  if (widget.vm.userHasBankingAccount)
                    _ExpandedButton(
                      title: statementLabel,
                      icon: Constants.statementsIcon,
                      onTap: widget.vm.didTapStatements,
                    ),
                ].separated(SizedBox(height: Tokens.spacing.s12)),
              ),
            ),
          ),
          HomeActionSection(
            title: 'Ferramentas de apoio',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ExpandedButton(
                  title: 'Meus documentos',
                  icon: Constants.documentsIcon,
                  onTap: () => Navigator.pushNamed(
                    context,
                    WalletViewController.route,
                    arguments: widget.vm.enterpriseId,
                  ),
                ),
                Visibility(
                  visible: widget.vm.isNationalSimpleOptant(),
                  child: _ExpandedButton(
                    title: 'Simulador de tributos',
                    icon: Constants.simulatorIcon,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const TaxSimulatorPage(),
                      ),
                    ),
                  ),
                ),
                Visibility(
                  visible: !widget.vm.userHasActiveBankingAccount && widget.vm.userHasBankingAccount,
                  child: _ExpandedButton(
                    title: 'Pix',
                    icon: Constants.pixIcon,
                    onTap: widget.vm.didTapTransfers,
                  ),
                ),
              ].separated(
                SizedBox(height: Tokens.spacing.s12),
              ),
            ),
          ).visibility(!widget.vm.userHasActiveBankingAccount),
          Divider(
            color: Tokens.colors.neutral.s200,
            thickness: 1,
          ),
          Visibility(
            visible: RemoteConfigProvider.instance.getBoolean(
              RemoteConfigValues.descubraMais.valueKey,
            ),
            child: HomeActionSection(
              padding: EdgeInsets.only(
                bottom: Tokens.spacing.s20,
              ),
              title: 'Descubra mais',
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxHeight: 146,
                ),
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.only(
                    left: Tokens.spacing.s20,
                    right: Tokens.spacing.s20,
                    bottom: Tokens.spacing.s4,
                  ),
                  physics: const ClampingScrollPhysics(),
                  itemCount: items.length,
                  separatorBuilder: (_, __) =>
                      SizedBox(width: Tokens.spacing.s12),
                  itemBuilder: (_, index) => SizedBox(
                    width: 330,
                    child: HomeCardWidget(
                      title: items[index].title,
                      subtitle: items[index].subtitle,
                      imageUrl: items[index].imageUrl,
                      onTap: () => {
                        widget.vm.didTapDiscoverMore(
                          items[index].link,
                        )
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ExpandedButton extends StatelessWidget {
  final String title;
  final String icon;
  final VoidCallback? onTap;

  const _ExpandedButton({
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(Tokens.borderRadius.r20),
        onTap: onTap,
        child: Ink(
          decoration: BoxDecoration(
            color: Tokens.colors.neutral.s100,
            borderRadius: BorderRadius.circular(Tokens.borderRadius.r20),
          ),
          padding: EdgeInsets.all(Tokens.spacing.s20),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: Tokens.typography.paragraph01Medium.copyWith(
                    color: Tokens.colors.neutralDark.s500,
                  ),
                ),
              ),
              SizedBox(width: Tokens.spacing.s12),
              SvgViewer(
                assetPath: icon,
                width: Tokens.spacing.s24,
                height: Tokens.spacing.s24,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
