import 'package:caveo/shared/mixins/form_progress_wizard.dart';
import 'package:flutter/material.dart';

class Signup extends StatefulWidget {
  @override
  _SignupState createState() => _SignupState();
}

class _SignupState extends State<Signup>
    with TickerProviderStateMixin, FormProgressWizard {
  TextEditingController textEditingController;
  TextEditingController addressNumberController;
  TextEditingController addressComplementController;

  String userName;
  String userCPF;
  String userEmail;
  String addressNumber;
  String addressComplement;

  @override
  void initState() {
    super.initState();
    textEditingController = new TextEditingController();
    addressNumberController = new TextEditingController();
    addressComplementController = new TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return buildFormWizardContainer(context);
  }

  @override
  List<Function(BuildContext context)> getFormWizardWidgets() {
    return [
      (context) => _buildFieldName(context),
      (context) => _buildFieldCPF(context),
      (context) => _buildFieldEndereco(context),
      (context) => _buildFieldEmail(context),
    ];
  }

  @override
  void applyState(Function callback) {
    setState(() {
      callback();
    });
  }

  @override
  void onFormSubmit(BuildContext context) {
    // TODO: implement onFormSubmit
    print("SUBMETER FORMULÁRIO");
  }

  @override
  void onStepSubmit(BuildContext context, {int index}) {
    print("STEP FINALIZADO: ${index}");
  }

  Widget _buildFieldSet(String label, Widget field) {
    return Column(
      children: <Widget>[
        Container(
          margin: EdgeInsets.symmetric(vertical: 20),
          child: Align(
            alignment: Alignment.topLeft,
            child: Text(
              label,
              textAlign: TextAlign.left,
              style: TextStyle(fontSize: 20),
            ),
          ),
        ),
        field,
      ],
    );
  }

  InputDecoration _buildInputDecoration(String placehold) {
    return InputDecoration(
        hintText: placehold,
        border: InputBorder.none,
        hintStyle: Theme.of(context).textTheme.headline4);
  }

  Widget _buildFieldName(BuildContext context) {
    return _buildFieldSet(
        "Digite o seu nome",
        TextFormField(
          controller: textEditingController,
          style: TextStyle(fontSize: 30),
          decoration: _buildInputDecoration("Digite aqui"),
          onChanged: (String value) async {
            setState(() {
              userName = value;
              validResponse = value.length > 0;
            });
          },
        ));
  }

  Widget _buildFieldCPF(BuildContext context) {
    return _buildFieldSet(
        "Digite o seu CPF",
        TextFormField(
          controller: textEditingController,
          style: TextStyle(fontSize: 30),
          decoration: _buildInputDecoration("CPF"),
          onChanged: (String value) async {
            setState(() {
              userCPF = value;
              validResponse = value.length > 0;
            });
          },
        ));
  }

  Widget _buildFieldEndereco(BuildContext context) {
    return _buildFieldSet(
        "Confirme o seu endereco",
        Column(
          children: [
            TextFormField(
              controller: addressNumberController,
              style: TextStyle(fontSize: 30),
              decoration: _buildInputDecoration("Qual o número"),
              onChanged: (String value) async {
                setState(() {
                  addressNumber = value;
                  validResponse = value.length > 0;
                });
              },
            ),
            TextFormField(
              controller: addressComplementController,
              style: TextStyle(fontSize: 30),
              decoration: _buildInputDecoration("Qual o complemento"),
              onChanged: (String value) async {
                setState(() {
                  addressComplement = value;
                  validResponse = value.length > 0;
                });
              },
            )
          ],
        ));
  }

  Widget _buildFieldEmail(BuildContext context) {
    return _buildFieldSet(
        "Digite o seu E-mail",
        TextFormField(
          controller: textEditingController,
          style: TextStyle(fontSize: 30),
          decoration: _buildInputDecoration("EMAIL"),
          onChanged: (String value) async {
            setState(() {
              userEmail = value;
              validResponse = value.length > 0;
            });
          },
        ));
  }

  @override
  void initializeForm(BuildContext context, {int index}) {
    switch (index) {
      case 0:
        textEditingController.text = userName;
        break;
      case 1:
        textEditingController.text = userCPF;
        break;
      case 2:
        addressNumberController.text = addressNumber;
        addressComplementController.text = addressComplement;
        break;
      case 3:
        textEditingController.text = userEmail;
        break;
    }
  }

  @override
  void resetForm(BuildContext context) {
    textEditingController.clear();
    addressNumberController.clear();
    addressComplementController.clear();
  }
}
