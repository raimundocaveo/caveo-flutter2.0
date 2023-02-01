import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../../../features/client_flow/client_flow_factory.dart';
import '../../../features/menu/registration_steps/registration_steps_view_controller.dart';
import '../../../features/menu/signature/signature_view_controller.dart';
import '../../../features/onboarding/onboarding_factory.dart';
import '../../../features/profile/profile_account_factory.dart';
import '../../../features/wallet/wallet/wallet_view_controller.dart';
import '../../../support/components/dialog_confirmation_message.dart';
import '../../../support/enums/nav_client_flow.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/event_trigger.dart';
import '../../../support/utils/localize.dart';
import '../../components/user_profile_widget.dart';
import '../../models/myself_model.dart';
import '../../providers/home_app_provider.dart';
import '../../services/auth_service.dart';
import '../../utils/check_function.dart';
import '../../utils/gradients.dart';
import '../../utils/launch_url.dart';
import '../auth/login.dart';
import '../bank/bank_view.dart';
import '../forms/empresa/empresa_form.dart';

enum Menu {
  myData,
  bankData,
  customers,
  exit,
  support,
  walletEnterprise,
  walletUser,
  registrationSteps,
  signature,
  documentCollection
}

class ProfilePage extends StatefulWidget {
  final Future<Myself> data;
  static const String route = '/menu';

  const ProfilePage({super.key, required this.data});

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final l10n = Localize.instance.l10n;

  @override
  void initState() {
    super.initState();
    CheckFunctions.checkHasCompany(context);
    EventTrigger.triggerEvent(event: Event.visualizou_perfil);
  }

  void _doLogout() {
    final authService = Provider.of<AuthService>(context, listen: false);
    final homeAppProvider = Provider.of<HomeAppProvider>(context, listen: false);

    authService.logout().whenComplete(() {
      homeAppProvider.resetTaxesCounter();
      final predicate = ModalRoute.withName('/');

      Navigator.pushNamedAndRemoveUntil(context, Login.route, predicate);
    });
  }

  final List<dynamic> menuItens = [
    {'label': 'Minha conta', 'icon': FontAwesomeIcons.userDoctor, 'menu': Menu.myData},
    {'label': 'Clientes', 'icon': FontAwesomeIcons.hospital, 'menu': Menu.customers},
    {'label': 'Assinatura', 'icon': FontAwesomeIcons.moneyCheckDollar, 'menu': Menu.signature},
    {'label': 'Coleta de documentos', 'icon': FontAwesomeIcons.fileCirclePlus, 'menu': Menu.documentCollection},
    {'label': 'Abertura de empresa', 'icon': FontAwesomeIcons.envelopeOpenText, 'menu': Menu.registrationSteps},
    {'label': 'Dados bancários', 'icon': FontAwesomeIcons.buildingColumns, 'menu': Menu.bankData},
    {'label': 'Meus documentos', 'icon': FontAwesomeIcons.file, 'menu': Menu.walletUser},
    {'label': 'Documentos da empresa', 'icon': FontAwesomeIcons.building, 'menu': Menu.walletEnterprise},
    {'label': 'Me ajuda', 'icon': FontAwesomeIcons.circleInfo, 'menu': Menu.support},
    {'label': 'Encerrar sessão', 'icon': FontAwesomeIcons.arrowRightFromBracket, 'menu': Menu.exit},
  ];

  Widget _buildListItem({required Menu menu, IconData? icon, String? label, String description = ''}) {
    final iconArrow = menu != Menu.exit ? const Icon(Icons.keyboard_arrow_right, color: Colors.white) : null;

    return ListTile(
      trailing: iconArrow,
      minLeadingWidth: 40,
      title: Text(
        label ?? '',
        style: ApplicationTypography.segoeRegular(14, ApplicationColors.white),
      ),
      leading: Icon(
        icon,
        size: 20,
        color: ApplicationColors.white,
      ),
      onTap: () => _onTapMenuItem(menu),
    );
  }

  Future<void> _onTapMenuItem(Menu menu) async {
    final authService = Provider.of<AuthService>(context, listen: false);

    switch (menu) {
      case Menu.myData:
        await Navigator.pushNamed(
          context,
          ProfileAccountFactory.route,
        );
        break;
      case Menu.bankData:
        await Navigator.push(context, MaterialPageRoute(builder: (context) => const BankView()));
        break;
      case Menu.support:
        await EventTrigger.triggerEvent(event: Event.visualizou_ajuda);
        await authService.whatsAppNumber().then((res) => LaunchUrl.launchInBrowser(res));
        break;
      case Menu.customers:
        final checkHasCompanySet = await CheckFunctions.checkHasCompany(context);
        if (checkHasCompanySet) {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ClientFlowFactory.selectClient(
                navigation: NavClientFlow.clientDetail,
                pageTitle: l10n.clientsLabel,
              ),
            ),
          );
        } else {
          await Navigator.push(context, MaterialPageRoute(builder: (_) => const EmpresaForm()));
        }
        break;
      case Menu.exit:
        await _showExitDialog();
        break;
      case Menu.walletUser:
        final myself = await authService.myself();
        final hasNoLink = myself.userDocument!.isEmpty;

        if (hasNoLink) {
          _showEmptyLinkDialog();
        } else {
          await Navigator.pushNamed(
            context,
            WalletViewController.route,
            arguments: myself.userDocument,
          );
        }
        break;
      case Menu.walletEnterprise:
        final myself = await authService.myself();
        final hasEnterprise = myself.enterprises!.isNotEmpty;
        final hasNoLink = hasEnterprise ? myself.enterprises?.first.enterpriseDocument?.isEmpty ?? false : true;
        await EventTrigger.triggerEvent(event: Event.visualizou_documentos);

        if (hasNoLink) {
          _showEmptyLinkDialog();
        } else {
          await Navigator.pushNamed(
            context,
            WalletViewController.route,
            arguments: myself.enterprises!.first.enterpriseDocument,
          );
        }
        break;
      case Menu.registrationSteps:
        await EventTrigger.triggerEvent(event: Event.visualizou_progresso_situacao_cadastro);
        final myself = await authService.myself();

        await Navigator.pushNamed(
          context,
          RegistrationStepsViewController.route,
          arguments: myself.cadastralStatus,
        );
        break;
      case Menu.signature:
        await EventTrigger.triggerEvent(event: Event.visualizou_assinatura);

        await Navigator.pushNamed(context, SignatureViewController.route);
        break;
      case Menu.documentCollection:
        final user = await authService.myself();
        await EventTrigger.triggerEvent(event: Event.visualizou_coleta_documentos);
        await Navigator.pushNamed(context, OnboardingFactory.onboardingRoute, arguments: user);
        break;
    }
  }

  Future _showExitDialog() {
    return showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(
          l10n.wantToLeaveLabel,
          style: ApplicationTypography.labelOptionDialog,
        ),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                style: TextButton.styleFrom(foregroundColor: Theme.of(context).primaryColor),
                child: Text(
                  l10n.noLabel,
                  style: ApplicationTypography.labelDestaque,
                ),
              ),
              TextButton(
                onPressed: () => _doLogout(),
                style: TextButton.styleFrom(
                  foregroundColor: Theme.of(context).primaryColor,
                ),
                child: Text(
                  l10n.yesLabel,
                  style: ApplicationTypography.labelDestaque,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: CaveoGradients.gradientBlue,
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 180,
                backgroundColor: ApplicationColors.transparent,
                flexibleSpace: FlexibleSpaceBar(
                  background: UserProfileWidget(
                    expanded: true,
                    data: widget.data,
                  ),
                ),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (_, index) {
                    final item = menuItens[index];
                    final Menu menu = item['menu'];
                    final String label = item['label'];
                    final IconData icon = item['icon'];
                    final String description = item['description'] ?? '';

                    return _buildListItem(
                      menu: menu,
                      icon: icon,
                      label: label,
                      description: description,
                    );
                  },
                  childCount: menuItens.length,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  void _showEmptyLinkDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return DialogConfirmMessage(
          textButtonConfirm: 'Voltar',
          isCancelButtonDisabled: true,
          onPressed: () => Navigator.pop(context),
          title: 'Os documentos ainda não foram cadastrados',
          subtitle: 'Sessão de documentos indisponível',
        );
      },
    );
  }
}
