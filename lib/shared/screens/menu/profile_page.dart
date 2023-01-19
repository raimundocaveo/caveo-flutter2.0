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
import '../../components/bottom_appbar_caveo.dart';
import '../../components/floating_button_caveo.dart';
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

class ProfilePage extends StatefulWidget {
  static const String route = '/menu';
  final Future<Myself> data;

  const ProfilePage({super.key, required this.data});

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

enum Menu {
  MEUSDADOS,
  DADOSBANCARIOS,
  CLIENTES,
  SAIR,
  SUPORTE,
  WALLETEENTERPRISE,
  WALLETUSER,
  registrationSteps,
  signature,
  documentCollection
}

class _ProfilePageState extends State<ProfilePage> {
  bool notifiationsEnabled = false;

  @override
  void initState() {
    CheckFunctions.checkHasCompany(context);
    EventTrigger.triggerEvent(event: Event.visualizou_perfil);

    super.initState();
  }

  Future<void> _doLogout(BuildContext context) async {
    final authService = Provider.of<AuthService>(context, listen: false);
    final homeAppProvider = Provider.of<HomeAppProvider>(context, listen: false);

    await authService.logout();
    homeAppProvider.resetTaxesCounter();

    await Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const Login()), (r) => false);
  }

  final List<dynamic> menuItens = [
    {'label': 'Minha conta', 'icon': FontAwesomeIcons.userDoctor, 'menu': Menu.MEUSDADOS},
    {'label': 'Clientes', 'icon': FontAwesomeIcons.hospital, 'menu': Menu.CLIENTES},
    {'label': 'Assinatura', 'icon': FontAwesomeIcons.moneyCheckDollar, 'menu': Menu.signature},
    {'label': 'Coleta de documentos', 'icon': FontAwesomeIcons.fileCirclePlus, 'menu': Menu.documentCollection},
    {'label': 'Abertura de empresa', 'icon': FontAwesomeIcons.envelopeOpenText, 'menu': Menu.registrationSteps},
    {'label': 'Dados bancários', 'icon': FontAwesomeIcons.buildingColumns, 'menu': Menu.DADOSBANCARIOS},
    {'label': 'Meus documentos', 'icon': FontAwesomeIcons.file, 'menu': Menu.WALLETUSER},
    {'label': 'Documentos da empresa', 'icon': FontAwesomeIcons.building, 'menu': Menu.WALLETEENTERPRISE},
    {'label': 'Me ajuda', 'icon': FontAwesomeIcons.circleInfo, 'menu': Menu.SUPORTE},
    {'label': 'Encerrar sessão', 'icon': FontAwesomeIcons.arrowRightFromBracket, 'menu': Menu.SAIR},
  ];

  Widget buildListItem(
    BuildContext context,
    Menu menu, {
    IconData? icon,
    String? label,
    String description = '',
    Function? callback,
  }) {
    const textStyle = ApplicationTypography.labelProfilePage;
    final iconData = Icon(
      icon,
      color: Colors.white,
      size: 20,
    );
    final iconArrow = menu != Menu.SAIR ? const Icon(Icons.keyboard_arrow_right, color: Colors.white) : null;
    final titleText = Text(label ?? '', style: textStyle);

    return ListTile(
      minLeadingWidth: 40,
      leading: iconData,
      title: titleText,
      trailing: iconArrow,
      visualDensity: const VisualDensity(vertical: -4),
      onTap: () {
        _onTapMenuItem(context, menu);
      },
    );
  }

  Future<void> _onTapMenuItem(BuildContext context, Menu menu) async {
    final authService = Provider.of<AuthService>(context, listen: false);

    switch (menu) {
      case Menu.MEUSDADOS:
        await Navigator.pushNamed(
          context,
          ProfileAccountFactory.route,
        );
        break;
      case Menu.DADOSBANCARIOS:
        await Navigator.push(context, MaterialPageRoute(builder: (context) => const BankView()));
        break;
      case Menu.SUPORTE:
        await EventTrigger.triggerEvent(event: Event.visualizou_ajuda);
        await authService.whatsAppNumber().then((res) => LaunchUrl.launchInBrowser(res));
        break;
      case Menu.CLIENTES:
        final checkHasCompanySet = await CheckFunctions.checkHasCompany(context);
        if (checkHasCompanySet) {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ClientFlowFactory.selectClient(
                navigation: NavClientFlow.clientDetail,
                pageTitle: 'Clientes',
              ),
            ),
          );
        } else {
          await Navigator.push(context, MaterialPageRoute(builder: (_) => const EmpresaForm()));
        }
        break;
      case Menu.SAIR:
        await _showExitDialog(context);
        break;
      case Menu.WALLETUSER:
        final myself = await authService.myself();
        final hasNoLink = myself.userDocument!.isEmpty;

        if (hasNoLink) {
          showEmptyLinkDialog();
        } else {
          await Navigator.pushNamed(
            context,
            WalletViewController.route,
            arguments: myself.userDocument,
          );
        }
        break;
      case Menu.WALLETEENTERPRISE:
        final myself = await authService.myself();
        final hasEnterprise = myself.enterprises!.isNotEmpty;
        final hasNoLink = hasEnterprise ? myself.enterprises?.first.enterpriseDocument?.isEmpty ?? false : true;
        await EventTrigger.triggerEvent(event: Event.visualizou_documentos);

        if (hasNoLink) {
          showEmptyLinkDialog();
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
        final myself = await authService.myself();
        final id = myself.enterprises?.first.id;
        await EventTrigger.triggerEvent(event: Event.visualizou_coleta_documentos);

        await Navigator.pushNamed(context, OnboardingFactory.onboardingRoute, arguments: id);
        break;
    }
  }

  Future _showExitDialog(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          'Deseja sair?',
          style: ApplicationTypography.labelOptionDialog,
        ),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: TextButton.styleFrom(foregroundColor: Theme.of(context).primaryColor),
                child: const Text(
                  'Não',
                  style: ApplicationTypography.labelDestaque,
                ),
              ),
              TextButton(
                onPressed: () {
                  _doLogout(context);
                },
                style: TextButton.styleFrom(
                  foregroundColor: Theme.of(context).primaryColor,
                ),
                child: const Text(
                  'Sim',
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
      floatingActionButton: const FloatingButtonCaveo(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: const BottomAppBarCaveo(setMain: false),
      body: Container(
        decoration: CaveoGradients.gradientBlue,
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                elevation: 0,
                expandedHeight: 180,
                automaticallyImplyLeading: false,
                backgroundColor: ApplicationColors.transparent,
                flexibleSpace: FlexibleSpaceBar(
                  background: UserProfileWidget(
                    expanded: true,
                    data: widget.data,
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: menuItens.length,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  separatorBuilder: (_, __) => const Divider(),
                  itemBuilder: (BuildContext context, int index) {
                    final item = menuItens[index];
                    final Menu menu = item['menu'];
                    final String label = item['label'];
                    final IconData icon = item['icon'];
                    final String description = item['description'] ?? '';

                    return buildListItem(context, menu, icon: icon, label: label, description: description);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showEmptyLinkDialog() {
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
