import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../support/styles/colors/application_colors.dart';
import '../../components/bottom_appbar_caveo.dart';
import '../../components/floating_button_caveo.dart';
import '../../components/user_profile_widget.dart';
import '../../icons/caveo_icons_icons.dart';
import '../../models/myself_model.dart';
import '../../services/auth_service.dart';
import '../../utils/app_text_styles.dart';
import '../../utils/check_function.dart';
import '../../utils/gradients.dart';
import '../../utils/launch_url.dart';
import '../auth/login.dart';
import '../bank/bank_view.dart';
import '../clientes/clientes_list.dart';
import 'account_profile_page.dart';

class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
}

enum Menu {MEUSDADOS, DADOSBANCARIOS, CLIENTES, SAIR, SUPORTE }

class _ProfilePageState extends State<ProfilePage> {
  bool notifiationsEnabled = false;

  @override
  void initState() {
    CheckFunctions.checkHasCompany(context);
    super.initState();
  }

  Future<void> _doLogout(BuildContext context) async {
    final authService = Provider.of<AuthService>(context, listen: false);
    await authService.logout();
    await Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => Login()), (r) => false);
  }

  final List<dynamic> menuItens = [
    {'label': 'Minha conta', 'icon': Icons.person_sharp, 'menu': Menu.MEUSDADOS},

    {'label': 'Clientes', 'icon': CaveoIcons.clientes, 'menu': Menu.CLIENTES},
    {'label': 'Dados bancários', 'icon': Icons.attach_money, 'menu': Menu.DADOSBANCARIOS},
    {'label': 'Me ajuda', 'icon': Icons.help_outline, 'menu': Menu.SUPORTE},
    {'label': 'Encerrar sessão', 'icon': CaveoIcons.sair, 'menu': Menu.SAIR},
  ];

  Widget buildListItem(BuildContext context, Menu menu,
      {IconData icon, String label, String description = '', Function callback}) {
    const textStyle = TextStyles.labelProfilePage;
    final iconData = Icon(icon, color: Colors.white);
    final iconArrow = menu != Menu.SAIR ? const Icon(Icons.keyboard_arrow_right, color: Colors.white) : null;
    final titleText = Text(label, style: textStyle);

    Text subtitleText;

    if (description != null && description.isNotEmpty) {
      subtitleText = Text(description, style: textStyle);
    }

    return ListTile(
      leading: iconData,
      title: titleText,
      subtitle: subtitleText,
      trailing: iconArrow,
      onTap: () {
        onTapMenuItem(context, menu);
      },
    );
  }

  Widget buildList(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      itemCount: menuItens.length,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      itemBuilder: (BuildContext context, int index) {
        final item = menuItens[index];
        final Menu menu = item['menu'];
        final String label = item['label'];
        final IconData icon = item['icon'];
        final String description = item['description'];

        return buildListItem(context, menu, icon: icon, label: label, description: description);
      },
      separatorBuilder: (BuildContext context, int index) => const Divider(),
    );
  }

  void _showClienteMenu(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => const ClientesList()));
  }

  Future<void> onTapMenuItem(BuildContext context, Menu menu, {dynamic value}) async {
    switch (menu) {
      case Menu.MEUSDADOS:
        await Navigator.push(context, MaterialPageRoute(builder: (context) =>  AccountProfilePage(profile: Myself(firstName: 'Marcio'))));

        break;
      case Menu.DADOSBANCARIOS:
        await Navigator.push(context, MaterialPageRoute(builder: (context) => const BankView()));
        break;
      case Menu.SUPORTE:
        final supportTools = Provider.of<AuthService>(context, listen: false);
        await supportTools.whatsAppNumber().then((res) => LaunchUrl.launchInBrowser(res));
        break;
      case Menu.CLIENTES:
        _showClienteMenu(context);
        break;
      case Menu.SAIR:
        await _showExitDialog(context);
        break;
    }
  }

  Future _showExitDialog(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          'Deseja sair?',
          style: TextStyles.labelOptionDialog,
        ),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  'Não',
                  style: TextStyles.labelDestaque,
                ),
                style: TextButton.styleFrom(primary: Theme.of(context).primaryColor),
              ),
              TextButton(
                onPressed: () {
                  _doLogout(context);
                },
                style: TextButton.styleFrom(
                  primary: Theme.of(context).primaryColor,
                ),
                child: const Text(
                  'Sim',
                  style: TextStyles.labelDestaque,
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
      backgroundColor: ApplicationColors.backgroundAppBarDefault,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: Container(
        padding: const EdgeInsets.only(top: 40),
        decoration: CaveoGradients.baseGradientDiagonal(context),
        child: Column(
          children: [
            const UserProfileWidget(expanded: true),
            buildList(context),
          ],
        ),
      ),
      bottomNavigationBar: const BottomAppBarCaveo(setMain: false),
    );
  }
}
