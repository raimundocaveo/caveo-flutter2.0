import 'package:caveo/shared/utils/fieldset.dart';
import 'package:caveo/shared/mixins/form_progress_wizard.dart';
import 'package:caveo/shared/utils/input.dart';
import 'package:flutter/material.dart';

class Signup extends StatefulWidget {
  @override
  _SignupState createState() => _SignupState();
}

class _SignupState extends State<Signup>
    with TickerProviderStateMixin, FormProgressWizard {
  TextEditingController textEditingController;

  String userName;
  String userCPF;
  String userEmail;
  String addressNumber;
  String addressComplement;

  @override
  void initState() {
    super.initState();
    textEditingController = new TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return buildFormWizardContainer(context);
  }

  @override
  List<Function(BuildContext context)> getFormWizardWidgets() {
    return [
      (context) => _buildFieldName(context),
      (context) => _buildFieldEmail(context),
      (context) => _buildFieldRG(context),
      (context) => _buildFieldCPF(context),
      (context) => _buildFieldSenha(context),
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
    Navigator.pop(context);
  }

  @override
  void onStepSubmit(BuildContext context, {int index}) {
    print("STEP FINALIZADO: $index");
  }

  // ignore: unused_element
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

  // ignore: unused_element
  InputDecoration _buildInputDecoration(String placehold) {
    return InputDecoration(
        hintText: placehold,
        isDense: true,
        border: UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xff999999)),
        ),
        hintStyle: Theme.of(context).textTheme.headline4);
  }

  Widget _buildFieldName(BuildContext context) {
    return FieldSet(
      label: "Qual é o seu nome completo?",
      child: ClearableInput(
        labelText: "",
        hint: "Seu nome",
        controller: textEditingController,
        onSaved: (String value) async {
          setState(() {
            userName = value;
            validResponse = value.length > 0;
          });
        },
      ),
    );
  }

  Widget _buildFieldCPF(BuildContext context) {
    return FieldSet(
      label: "Digite seu CPF",
      child: ClearableInput(
        labelText: "",
        hint: "000.000.000-00",
        controller: textEditingController,
        onSaved: (String value) async {
          setState(() {
            userName = value;
            validResponse = value.length > 0;
          });
        },
      ),
    );
  }

  Widget _buildFieldRG(BuildContext context) {
    return FieldSet(
        label: "Digite seu RG",
        child: Column(children: [
          ClearableInput(
            labelText: "",
            hint: "00.000.000-0",
            controller: textEditingController,
            onSaved: (String value) async {
              setState(() {
                userName = value;
                validResponse = value.length > 0;
              });
            },
          ),
          HelpBalloon(
              title: "Por que preciso dizer meu RG?",
              content:
                  "Como somos um servico de contabilidade, precisamos confirmar o seu RG e CPF"),
        ]));
  }

  Widget _buildFieldEmail(BuildContext context) {
    return FieldSet(
      label: "Digite seu e-mail",
      child: ClearableInput(
        labelText: "",
        hint: "seuemail@email.com",
        controller: textEditingController,
        onSaved: (String value) async {
          setState(() {
            userName = value;
            validResponse = value.length > 0;
          });
        },
      ),
    );
  }

  Widget _buildFieldSenha(BuildContext context) {
    return Column(
      children: [
        FieldSet(
          label: "Digite sua senha para este aplicativo",
          child: PasswordInput(
            hint: "",
            controller: textEditingController,
            onChange: (String value) async {
              setState(() {
                userName = value;
                validResponse = value.length > 0;
              });
            },
          ),
        ),
        FieldSet(
          label: "Confirme a senha",
          child: PasswordInput(
            hint: "",
            controller: textEditingController,
            onChange: (String value) async {
              setState(() {
                userName = value;
                validResponse = value.length > 0;
              });
            },
          ),
        ),
      ],
    );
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
        textEditingController.text = userCPF;
        break;
      case 3:
        textEditingController.text = userEmail;
        break;
    }
  }

  @override
  void resetForm(BuildContext context) {
    textEditingController.clear();
    FocusScope.of(context).requestFocus(FocusNode());
  }

  @override
  String getFormTitle() {
    return "Cadastro";
  }
}
