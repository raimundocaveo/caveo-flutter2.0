import 'package:caveo/shared/components/user_profile_widget.dart';
import 'package:caveo/shared/icons/caveo_icons_icons.dart';
import 'package:caveo/shared/screens/auth/login.dart';
import 'package:caveo/shared/screens/clientes/clientes_list.dart';
import 'package:caveo/shared/screens/forms/empresa/empresa_form.dart';
import 'package:caveo/shared/services/auth_service.dart';
import 'package:caveo/shared/utils/gradients.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
}

enum Menu { NOTIFICACOES, MINHA_CONTA, PAGAMENTOS, CLIENTES, CERTIFICADO, SAIR }

class _ProfilePageState extends State<ProfilePage> {
  bool notifiationsEnabled = false;

  Future<void> _doLogout(BuildContext context) async {
    final authService = Provider.of<AuthService>(context, listen: false);
    await authService.logout();
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => Login()), (r) => false);
  }

  final List<dynamic> menuItens = [
    {"label": "Notificacoes", "description": "Deseja receber notificacoes do aplicativo?", "menu": Menu.NOTIFICACOES},
    {"label": "Minha conta", "icon": CaveoIcons.conta, "menu": Menu.MINHA_CONTA},
    {"label": "Pagamentos", "icon": CaveoIcons.cartao, "menu": Menu.PAGAMENTOS},
    {"label": "Clientes", "icon": CaveoIcons.clientes, "menu": Menu.CLIENTES},
    {"label": "Certificado", "icon": CaveoIcons.quality, "menu": Menu.CERTIFICADO},
    {"label": "Encerrar sessão", "icon": CaveoIcons.sair, "menu": Menu.SAIR},
  ];

  Widget buildListItem(BuildContext context, Menu menu, {IconData icon, String label, String description = "", Function callback}) {
    final textStyle = TextStyle(color: Colors.white);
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
      padding: const EdgeInsets.all(4),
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

  // _showContaMenu(BuildContext context) {
  //   Navigator.push(
  //       context, MaterialPageRoute(builder: (context) => EditProfile()));
  // }

  _showContaComplementoMenu(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => EmpresaForm()));
  }

  void onTapMenuItem(BuildContext context, Menu menu, {dynamic value}) {
    switch (menu) {
      case Menu.NOTIFICACOES:
        // TODO: Handle this case.
        break;
      case Menu.MINHA_CONTA:
        // _showContaMenu(context);
        _showContaComplementoMenu(context);
        // TODO: Handle this case (link above does not work).
        break;
      case Menu.PAGAMENTOS:
        // TODO: Handle this case.
        break;
      case Menu.CLIENTES:
        _showClienteMenu(context);
        break;
      case Menu.CERTIFICADO:
        // TODO: Handle this case.
        break;
      case Menu.SAIR:
        _doLogout(context);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
          padding: const EdgeInsets.only(top: 32),
          decoration: CaveoGradients.baseGradient(context),
          child: Column(
            children: [
              Hero(
                tag: "user_profile_widget",
                child: UserProfileWidget(expanded: true),
              ),
              buildList(context)
            ],
          )),
    );
  }
}
