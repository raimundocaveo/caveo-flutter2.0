import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';

import '../../../support/components/continue_button.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/event_trigger.dart';
import '../../components/detail_row.dart';
import '../../models/myself_model.dart';
import '../../providers/home_app_provider.dart';
import '../../services/auth_service.dart';
import '../../utils/gradients.dart';
import '../../utils/string_utils.dart';
import '../../utils/validators.dart';
import '../home/main_view.dart';

class AccountProfilePage extends StatefulWidget {
  const AccountProfilePage({Key key}) : super(key: key);

  @override
  AccountProfilePagelState createState() => AccountProfilePagelState();
}

class AccountProfilePagelState extends State<AccountProfilePage> {
  String labelButton;
  bool submitProgress = false;
  Myself account = Myself();
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _controllerInputCrm = TextEditingController(text: '');
  final TextEditingController _controllerInputPhoneNumber = TextEditingController(text: '');

  @override
  void initState() {
    EventTrigger.triggerEvent(event: Event.visualizou_minha_conta);
    super.initState();
  }

  @override
  void dispose() {
    _controllerInputCrm.dispose();
    _controllerInputPhoneNumber.dispose();
    super.dispose();
  }

  Widget get _buttonWidget {
    if (submitProgress) {
      return ContinueButton(
        label: labelButton,
        submitProgress: true,
        onPressed: () {
          context.read<AuthService>().updateAccount(
                crm: _controllerInputCrm.text,
                phoneNumber: _controllerInputPhoneNumber.text,
              );
          context.read<HomeAppProvider>().updateCrmNumber(_controllerInputCrm.text);
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const MainView()),
            (route) => false,
          );
        },
      );
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        flexibleSpace: Container(
          decoration: CaveoGradients.baseGradient(context),
        ),
        title: const Text('Minha Conta', style: ApplicationTypography.appbarText),
      ),
      body: FutureBuilder<Myself>(
          future: context.read<AuthService>().myself(force: true),
          builder: (BuildContext context, AsyncSnapshot<Myself> snapshot) {
            if (snapshot.hasData) {
              return Padding(
                padding: const EdgeInsets.only(top: 16.0, left: 8.0, right: 8.0),
                child: ListView(
                  children: [
                    const Text(
                      'Dados pessoais',
                      style: ApplicationTypography.titleLogin,
                      textAlign: TextAlign.center,
                    ),
                    DetailRow(
                      title: 'Nome',
                      body: snapshot.data.name,
                      icon: Icons.person,
                    ),
                    DetailRow(
                      title: 'E-mail',
                      body: snapshot.data.email,
                      icon: Icons.email,
                    ),
                    DetailRow(
                      title: 'Telefone',
                      body: _smartStringPhoneNumber(snapshot.data.phone),
                      icon: Icons.phone_android_sharp,
                      trailing: IconButton(
                        onPressed: () {
                          setState(() {
                            _newPhoneNumber();
                          });
                        },
                        icon: const Icon(Icons.edit),
                      ),
                    ),
                    DetailRow(
                      title: 'CRM',
                      body: _smartStringCrm(snapshot.data.crm),
                      icon: Icons.account_box_rounded,
                      trailing: IconButton(
                        onPressed: () {
                          setState(() {
                            _newCrmNumber();
                          });
                        },
                        icon: const Icon(Icons.edit),
                      ),
                    ),
                    _enterpriseDetails(snapshot.data),
                  ],
                ),
              );
            }
            if (snapshot.hasError) {
              return const Center(child: Text('Tente novamente mais tarde', style: ApplicationTypography.titleName));
            }
            return const SizedBox();
          }),
      floatingActionButton: _buttonWidget,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _enterpriseDetails(Myself myself) {
    if (myself.enterprises?.isEmpty ?? true) return const SizedBox();

    return Column(
      children: [
        const Divider(),
        const Text(
          'Dados jurídicos',
          style: ApplicationTypography.titleLogin,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 10),
        DetailRow(
          title: 'Empresa',
          body: myself.enterprises.first.name,
          icon: Icons.business,
        ),
        DetailRow(
          title: 'CNPJ',
          icon: Icons.receipt,
          body: StringUtils.formatCnpj(myself.enterprises.first.documentNumber),
        ),
      ],
    );
  }

  String _smartStringCrm(String initialString) {
    if (_controllerInputCrm.text == '') {
      _controllerInputCrm.text = initialString;
      return initialString;
    }
    return _controllerInputCrm.text;
  }

  String _smartStringPhoneNumber(String initialString) {
    if (_controllerInputPhoneNumber.text == '') {
      _controllerInputPhoneNumber.text = initialString;
      return initialString;
    }
    return _controllerInputPhoneNumber.text;
  }

  final phoneFormatter = MaskTextInputFormatter(mask: '(##) #########', filter: {'#': RegExp(r'[0-9]')});

  Future _newPhoneNumber() {
    return showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return Form(
            key: _formKey,
            child: AlertDialog(
              title: const Text(
                'Novo telefone',
                style: ApplicationTypography.titleLogin,
              ),
              content: TextFormField(
                keyboardType: TextInputType.phone,
                inputFormatters: [phoneFormatter],
                controller: _controllerInputPhoneNumber,
                decoration: const InputDecoration(hintText: '(00) 00000-0000'),
                validator: (value) {
                  if (value.isEmpty) {
                    return 'Informe um telefone';
                  }
                  if (!Validator.isPhoneNumber(value)) {
                    return 'Informe um telefone válido';
                  }
                  return null;
                },
                onSaved: (value) {
                  account.phone = value;
                },
              ),
              actions: <Widget>[
                ElevatedButton(
                  style: ElevatedButton.styleFrom(primary: ApplicationColors.error),
                  child: const Text('Cancelar'),
                  onPressed: () {
                    setState(() {
                      _controllerInputPhoneNumber.text = '';
                      Navigator.pop(context);
                    });
                  },
                ),
                ElevatedButton(
                  child: const Text('Inserir'),
                  onPressed: () {
                    setState(() {
                      if (_formKey.currentState.validate()) {
                        labelButton = 'Salvar';
                        Navigator.pop(context);
                        submitProgress = true;
                        EventTrigger.triggerEvent(event: Event.editou_telefone);
                        _formKey.currentState.save();
                      }
                    });
                  },
                ),
              ],
            ),
          );
        });
  }

  Future _newCrmNumber() {
    return showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return Form(
            key: _formKey,
            child: AlertDialog(
              title: const Text(
                'Novo CRM',
                style: ApplicationTypography.titleLogin,
              ),
              content: TextFormField(
                controller: _controllerInputCrm,
                validator: (value) {
                  if (value.isEmpty) {
                    return 'Informe um CRM';
                  }
                  if (!Validator.isCRM(value)) {
                    return 'Informe um CRM válido';
                  }
                  return null;
                },
                onSaved: (value) {
                  Validator.isCRM(value);
                },
              ),
              actions: <Widget>[
                ElevatedButton(
                  child: const Text('Cancelar'),
                  style: ElevatedButton.styleFrom(primary: ApplicationColors.error),
                  onPressed: () {
                    setState(() {
                      _controllerInputCrm.text = '';
                      Navigator.pop(context);
                    });
                  },
                ),
                ElevatedButton(
                  child: const Text('Inserir'),
                  onPressed: () {
                    setState(() {
                      if (_formKey.currentState.validate()) {
                        labelButton = 'Salvar';
                        submitProgress = true;
                        _formKey.currentState.save();
                        EventTrigger.triggerEvent(event: Event.editou_CRM);
                        Navigator.pop(context);
                      }
                    });
                  },
                ),
              ],
            ),
          );
        });
  }
}
