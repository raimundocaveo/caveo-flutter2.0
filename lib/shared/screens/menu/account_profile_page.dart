import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../components/detail_row.dart';
import '../../models/myself_model.dart';
import '../../services/auth_service.dart';
import '../../utils/app_text_styles.dart';
import '../../utils/gradients.dart';
import '../../utils/string_utils.dart';

class AccountProfilePage extends StatefulWidget {
  final Myself profile;

  const AccountProfilePage({Key key, @required this.profile}) : super(key: key);

  @override
  AccountProfilePagelState createState() => AccountProfilePagelState();
}

class AccountProfilePagelState extends State<AccountProfilePage> {
  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        flexibleSpace: Container(
          decoration: CaveoGradients.baseGradient(context),
        ),
        title: const Text('Minha Conta', style: TextStyles.appbarText),
      ),
      body: FutureBuilder<Myself>(
          future: authService.myself(),
          builder: (BuildContext context, AsyncSnapshot<Myself> snapshot) {
            if (snapshot.hasData) {
              return Padding(
                padding: const EdgeInsets.only(top: 16.0, left: 8.0, right: 8.0),
                child: ListView(
                  children: [
                    const Text(
                      'Dados pessoais',
                      style: TextStyles.titleLogin,
                      textAlign: TextAlign.center,
                    ),
                    DetailRow(
                      title: 'Nome',
                      body: snapshot.data.firstName,
                      icon: Icons.person,
                    ),
                    DetailRow(
                      title: 'E-mail',
                      body: snapshot.data.email,
                      icon: Icons.email,
                    ),
                    DetailRow(
                      title: 'Telefone',
                      body: snapshot.data.empresa.telefone,
                      icon: Icons.phone_android_sharp,
                    ),
                    DetailRow(
                      title: 'CRM',
                      body: snapshot.data.profile.crm,
                      icon: Icons.account_box_rounded,
                    ),
                    const Divider(),
                    const Text(
                      'Dados jurídicos',
                      style: TextStyles.titleLogin,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10,),
                    DetailRow(
                      title: 'Empresa',
                      body: snapshot.data.empresa.nome,
                      icon: Icons.business,
                    ),
                    DetailRow(
                      title: 'CNPJ',
                      body: StringUtils.formatCnpj(snapshot.data.empresa.numeroDocumento),
                      icon: Icons.receipt,
                    ),
                  ],
                ),
              );
            }
            if (snapshot.hasError) {
              return const Center(child: Text('Tente novamente mais tarde', style: TextStyles.titleName));
            }
            return const SizedBox();
          }),
    );
  }
}
