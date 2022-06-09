import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../support/components/continue_button.dart';
import '../../components/detail_row.dart';
import '../../components/rounded_button.dart';
import '../../models/myself_model.dart';
import '../../services/auth_service.dart';
import '../../utils/app_text_styles.dart';
import '../../utils/gradients.dart';
import '../../utils/string_utils.dart';

class AccountProfilePage extends StatefulWidget {
  const AccountProfilePage({Key key}) : super(key: key);

  @override
  AccountProfilePagelState createState() => AccountProfilePagelState();
}

class AccountProfilePagelState extends State<AccountProfilePage> {
  String labelButton = 'Teste';
  bool submitProgress = false;
  final TextEditingController _controller = TextEditingController(text: '');

  @override
  Widget build(BuildContext context) {
    print('buildou');
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        flexibleSpace: Container(
          decoration: CaveoGradients.baseGradient(context),
        ),
        title: const Text('Minha Conta', style: TextStyles.appbarText),
      ),
      body: FutureBuilder<Myself>(
          future: context.read<AuthService>().myself(),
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
                      body: _smartString(snapshot.data.empresa.telefone),
                      icon: Icons.phone_android_sharp,
                      trailing: IconButton(
                        onPressed: () {
                          setState(() {
                            _newCrm();
                          });
                        },
                        icon: const Icon(Icons.edit),
                      ),
                    ),
                    DetailRow(
                      title: 'CRM',
                      body: snapshot.data.profile.crm,
                      icon: Icons.account_box_rounded,
                      trailing: IconButton(
                        onPressed: () {
                          setState(() {
                            snapshot.data.profile.crm = 'CRM NOVO';
                          });
                        },
                        icon: const Icon(Icons.edit),
                      ),
                    ),
                    const Divider(),
                    const Text(
                      'Dados jurídicos',
                      style: TextStyles.titleLogin,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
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
      floatingActionButton: submitProgress
          ? ContinueButton(
              label: labelButton,
              submitProgress: true,
            )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  String _smartString(String initialString){
    if(_controller.text == ''){
      return initialString;
    }
    return _controller.text;
  }
  Future _newCrm() {
    return showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return AlertDialog(
            title: const Text(
              'Novo telefone',
              style: TextStyles.titleLogin,
            ),
            content: TextFormField(
              controller: _controller,
              onChanged: (value) {
                setState(() {
                  // valueText = value;
                });
              },
              validator: (value) {
               print(value);
              },

              //controller: _textFieldController,
              decoration: InputDecoration(),
            ),
            actions: <Widget>[
              ElevatedButton(
                child: const Text('Cancelar'),
                onPressed: () {
                  setState(() {
                    labelButton = 'Cancelar';
                    _controller.text = '';
                    submitProgress = !submitProgress;
                    Navigator.pop(context);
                  });
                },
              ),
              ElevatedButton(
                child: const Text('Inserir'),
                onPressed: () {
                  setState(() {
                    labelButton = 'Inserir';
                    _controller.text = '';
                    submitProgress = !submitProgress;
                    print(submitProgress);
                    Navigator.pop(context);
                  });
                },
              ),
            ],
          );
        });
  }
}
