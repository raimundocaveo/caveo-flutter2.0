import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../components/bottom_appbar_caveo.dart';
import '../../components/floating_button_caveo.dart';
import '../../components/user_profile_widget.dart';
import '../../icons/caveo_icons_icons.dart';
import '../../services/auth_service.dart';
import '../../utils/app_text_styles.dart';
import '../../utils/check_function.dart';
import '../../utils/gradients.dart';
import '../../utils/launch_url.dart';
import '../auth/login.dart';
import '../clientes/clientes_list.dart';
import '../forms/empresa/empresa_form.dart';

class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
}

enum Menu { NOTIFICACOES, MINHA_CONTA, PAGAMENTOS, CLIENTES, CERTIFICADO, SAIR, SUPORTE }

class _ProfilePageState extends State<ProfilePage> {
  bool notifiationsEnabled = false;

  @override
  void initState() {
    CheckFunctions.checkHasCompany(context);
  }


  Future<void> _doLogout(BuildContext context) async {
    final authService = Provider.of<AuthService>(context, listen: false);
    await authService.logout();
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => Login()), (r) => false);
  }

  final List<dynamic> menuItens = [
    {'label': 'Clientes', 'icon': CaveoIcons.clientes, 'menu': Menu.CLIENTES},
    {'label': 'Me ajuda', 'icon': Icons.help_outline, 'menu': Menu.SUPORTE},
    {'label': 'Encerrar sessão', 'icon': CaveoIcons.sair, 'menu': Menu.SAIR},
  ];

  Widget buildListItem(BuildContext context, Menu menu, {IconData icon, String label, String description = '', Function callback}) {
    final textStyle = TextStyles.labelProfilePage;
    final iconData = Icon(icon, color: Colors.white);
    final iconArrow = menu != Menu.SAIR ? Icon(Icons.keyboard_arrow_right, color: Colors.white) : null;
    final titleText = Text(label, style: textStyle);

    Text subtitleText;

    if (description != null && description.isNotEmpty) {
      subtitleText = Text(description, style: textStyle);
    }

    if (menu == Menu.NOTIFICACOES) {
      return SwitchListTile(
        title: titleText,
        subtitle: subtitleText,
        value: notifiationsEnabled,
        onChanged: (bool value) {
          setState(() {
            onTapMenuItem(context, menu, value: value);
          });
        },
      );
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
      padding: const EdgeInsets.symmetric(horizontal: 12),
      itemCount: menuItens.length,
      itemBuilder: (BuildContext context, int index) {
        dynamic item = menuItens[index];
        String label = item['label'];
        String description = item['description'];
        IconData icon = item['icon'];
        Menu menu = item['menu'];

        return buildListItem(context, menu, icon: icon, label: label, description: description);
      },
      separatorBuilder: (BuildContext context, int index) => const Divider(),
    );
  }

  _showClienteMenu(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => ClientesList()));
  }

  _showContaComplementoMenu(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => EmpresaForm()));
  }
  Future<void> _launchInBrowser(String url) async {
    print('URL $url');

    if (await canLaunch(url)) {
      await launch(
        url,
        forceSafariVC: false,
        forceWebView: false,
      );
    } else {
      throw 'Não foi possível acessar a url $url';
    }
  }

  void onTapMenuItem(BuildContext context, Menu menu, {dynamic value}) async {
    switch (menu) {
      case Menu.NOTIFICACOES:
        // TODO: Handle this case.
        break;
      case Menu.MINHA_CONTA:
        // TODO: Handle this case (link above does not work).
        break;
      case Menu.PAGAMENTOS:
        // TODO: Handle this case.
        break;
      case Menu.SUPORTE:
        AuthService suporte = Provider.of<AuthService>(context, listen: false);
        await suporte.whatsAppNumber().then((res) => LaunchUrl.launchInBrowser(res));
        break;
      case Menu.CLIENTES:
        _showClienteMenu(context);
        break;
      case Menu.CERTIFICADO:
        // TODO: Handle this case.
        break;
      case Menu.SAIR:
        _showExitDialog(context);
        break;
    }
  }

  Future _showExitDialog(BuildContext context) {
    return showDialog(
        context: context,
        builder: (context) =>
            AlertDialog(
              title: Text('Deseja sair?', style: TextStyles.labelOptionDialog,),
              actions: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      style: TextButton.styleFrom(
                        primary: Theme
                            .of(context)
                            .primaryColor,
                      ),
                      child: Text('Não', style: TextStyles.labelDestaque,),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    TextButton(
                      style: TextButton.styleFrom(
                        primary: Theme
                            .of(context)
                            .primaryColor,
                      ),
                      child: Text('Sim', style: TextStyles.labelDestaque,),
                      onPressed: () {
                        _doLogout(context);
                      },
                    ),
                  ],
                )
              ],
            ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffE9EEF6),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingButtonCaveo(),
      body: Container(
          padding: const EdgeInsets.only(top: 40),
          decoration: CaveoGradients.baseGradientDiagonal(context),
          child: Column(
            children:  [
              UserProfileWidget(expanded: true),
              buildList(context),
            ],
          )),
      bottomNavigationBar: BottomAppBarCaveo(setMain: false),

    );
  }
}
