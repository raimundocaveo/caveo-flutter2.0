import 'package:caveo/shared/components/cnpj_detalhes.dart';
import 'package:caveo/shared/models/cep_info_model.dart';
import 'package:caveo/shared/models/cnpj_info_model.dart';
import 'package:caveo/shared/services/ferramenta_service.dart';
import 'package:caveo/shared/utils/alert_utils.dart';
import 'package:caveo/shared/utils/fieldset.dart';
import 'package:caveo/shared/mixins/form_progress_wizard.dart';
import 'package:caveo/shared/utils/input.dart';
import 'package:caveo/shared/utils/validators.dart';
import 'package:flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';

class ClienteForm extends StatefulWidget {
  @override
  _ClienteFormState createState() => _ClienteFormState();
}

class _ClienteFormState extends State<ClienteForm>
    with TickerProviderStateMixin, FormProgressWizard {
  TextEditingController textEditingController;
  TextEditingController passwordController;
  TextEditingController passwordConfirmationController;

  String documento;
  String nomeResponsavel;
  String telefone;
  String email;
  String cep;

  bool cepRequired = false;

  CNPJInfo cnpjInfo;
  CEPInfo cepInfo;

  final cpfcnpjFormatter = MaskTextInputFormatter(
      mask: '###.###.###-###', filter: {"#": RegExp(r'[0-9]')});

  final cepFormatter = MaskTextInputFormatter(
      mask: '#####-###', filter: {"#": RegExp(r'[0-9]')});

  final phoneFormatter = MaskTextInputFormatter(
      mask: '(##) ##########', filter: {"#": RegExp(r'[0-9]')});

  final checkChar = new RegExp(r'[a-zA-Z]+');
  final checkNum = new RegExp(r'[0-9]+');

  @override
  void initState() {
    super.initState();
    textEditingController = new TextEditingController();
    passwordController = new TextEditingController();
    passwordConfirmationController = new TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return buildFormWizardContainer(context);
  }

  List<Function(BuildContext context)> getDefaultWidgets() {
    return [
      (context) => _buildDocumentField(context),
      (context) => _buildCNPJDetalhes(context),
      (context) => _buildNomeField(context),
      (context) => _buildEmailField(context),
      (context) => _buildTelefoneField(context),
    ];
  }

  List<Function(BuildContext context)> getCEPMissingWidgets() {
    List<Function(BuildContext context)> defaultPages = getDefaultWidgets();
    defaultPages.insert(
      2,
      (context) => _buildCEPField(context),
    );
    return defaultPages;
  }

  @override
  List<Function(BuildContext context)> getFormWizardWidgets() {
    if (cepRequired) {
      return getCEPMissingWidgets();
    } else {
      return getDefaultWidgets();
    }
  }

  @override
  Future<bool> isValidForm({int index}) async {
    final ferramentaService =
        Provider.of<FerramentaService>(context, listen: false);
    switch (index) {
      case 2:
        final responseCep = await ferramentaService.consultarCEP(cep);
        setState(() {
          cepInfo = responseCep;
        });
        break;
      default:
        return true;
    }
    return false;
  }

  @override
  void applyState(Function callback) {
    setState(() {
      callback();
    });
  }

  @override
  void onFormSubmit(BuildContext context) async {
    Flushbar loadingBar = AlertUtils.notifyLoading(
        title: "Aguarde", message: "Cadastrando cliente");

    loadingBar..show(context);
    try {
      notifySuccess(context);
    } catch (e) {
      notifyFailure(context, "Não foi possível cadastrar o cliente");
    } finally {
      loadingBar.dismiss();
    }
  }

  notifyFailure(BuildContext context, String message) {
    AlertUtils.notify(
      context: context,
      title: "Erro",
      message: message,
      color: Theme.of(context).errorColor,
      icon: Icons.error,
      iconColor: Theme.of(context).errorColor,
    );
  }

  notifySuccess(BuildContext context) {
    AlertUtils.notify(
      context: context,
      message: "Cliente cadastrado.",
      color: Theme.of(context).primaryColor,
      icon: Icons.check,
      iconColor: Theme.of(context).primaryColor,
    );
  }

  @override
  void onStepSubmit(BuildContext context, {int index}) async {
    final ferramentaService =
        Provider.of<FerramentaService>(context, listen: false);
    if (index == 0) {
      try {
        final responseCNPJ = await ferramentaService.consultarCNPJ(documento);
        if (responseCNPJ.cep != null && responseCNPJ.cep.isNotEmpty) {
          final responseCep =
              await ferramentaService.consultarCEP(responseCNPJ.cep);
          setState(() {
            cepInfo = responseCep;
          });
        } else {
          cepRequired = true;
        }

        setState(() {
          cnpjInfo = responseCNPJ;
        });
      } catch (e) {
        print(e.toString());
      }
    }
  }

  Widget _buildCNPJDetalhes(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: Text("Confirme seus dados",
                style: Theme.of(context)
                    .textTheme
                    .headline6
                    .copyWith(fontWeight: FontWeight.bold)),
          ),
          CNPJDetalhes(
            cnpjInfo: cnpjInfo,
          )
        ],
      ),
    );
  }

  Widget _buildDocumentField(BuildContext context) {
    return FieldSet(
      label: "Cadastre seu cliente, pode ser uma pessoa, clínica ou hospital",
      child: ClearableInput(
        labelText: "",
        hint: "CPF ou CNPJ",
        inputFormatters: [cpfcnpjFormatter],
        onCleared: () {
          cpfcnpjFormatter.clear();
        },
        onChange: () {
          if (cpfcnpjFormatter.getUnmaskedText().length > 11) {
            cpfcnpjFormatter.updateMask(
                mask: '##.###.###/####-##', filter: {"#": RegExp(r'[0-9]')});
          } else {
            cpfcnpjFormatter.updateMask(mask: '###.###.###-###');
          }
        },
        controller: textEditingController,
        validator: (String value) {
          if (value.isEmpty || value.length < 11) {
            return "Digite um CPF ou CNPJ valido";
          }
          if (value.length != 11 && !Validator.isCPF(value)) {
            return "CPF inválido";
          }
          if (value.length != 14 && !Validator.isCNPJ(value)) {
            return "CNPJ inválido";
          }
        },
        onSaved: (String value) async {
          setState(() {
            documento = value;
            validResponse = Validator.isCNPJ(value);
          });
        },
      ),
    );
  }

  Widget _buildCEPField(BuildContext context) {
    return FieldSet(
      label: "Digite o CEP do cliente",
      child: ClearableInput(
        labelText: "",
        inputFormatters: [cepFormatter],
        onCleared: () {
          cepFormatter.clear();
        },
        controller: textEditingController,
        validator: (String value) {
          if (value.isEmpty || value.length < 8) {
            return "Digite um CEP valido";
          }
        },
        onSaved: (String value) async {
          setState(() {
            cep = value;
            validResponse = false;
          });
        },
      ),
    );
  }

  Widget _buildEmailField(BuildContext context) {
    return FieldSet(
      label: "Qual o email?",
      child: ClearableInput(
        labelText: "",
        hint: "nome@email.com",
        controller: textEditingController,
        validator: (String value) {
          if (value.isEmpty) {
            return "Digite o email";
          }

          if (!Validator.isEmail(value)) {
            return "Email inválido";
          }
        },
        onSaved: (String value) async {
          setState(() {
            email = value;
            validResponse = Validator.isEmail(value);
          });
        },
      ),
    );
  }

  Widget _buildTelefoneField(BuildContext context) {
    return FieldSet(
      label: "Qual o telefone?",
      child: ClearableInput(
        labelText: "",
        hint: "(00) 0000.0000",
        onCleared: () {
          phoneFormatter.clear();
        },
        inputFormatters: [phoneFormatter],
        controller: textEditingController,
        validator: (String value) {
          if (value.isEmpty) {
            return "Digite o telefone";
          }

          if (!Validator.isPhoneNumber(value)) {
            return "Telefone inválido";
          }
        },
        onSaved: (String value) async {
          setState(() {
            email = value;
            validResponse = Validator.isPhoneNumber(value);
          });
        },
      ),
    );
  }

  Widget _buildNomeField(BuildContext context) {
    return FieldSet(
      label: "Qual o nome do responsável?",
      child: ClearableInput(
        labelText: "",
        hint: "nome completo",
        controller: textEditingController,
        validator: (String value) {
          if (value.isEmpty) {
            return "Digite o nome do responsável";
          }
        },
        onSaved: (String value) async {
          setState(() {
            nomeResponsavel = value;
          });
        },
      ),
    );
  }

  @override
  void initializeForm(BuildContext context, {int index}) {
    switch (index) {
      case 0:
        textEditingController.text = documento;
        break;
      case 1:
        textEditingController.text = nomeResponsavel;
        break;
      case 2:
        if (cepRequired) {
          textEditingController.text = cep;
        } else {
          textEditingController.text = telefone;
        }
        break;
      case 3:
        textEditingController.text = email;
        break;
    }
  }

  @override
  void resetForm(BuildContext context) {
    cpfcnpjFormatter.clear();
    textEditingController.clear();
    FocusScope.of(context).requestFocus(FocusNode());
  }

  @override
  String getFormTitle() {
    return "Cadastro de cliente";
  }
}
