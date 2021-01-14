import 'package:caveo/shared/components/cep_detalhes.dart';
import 'package:caveo/shared/components/cnpj_detalhes.dart';
import 'package:caveo/shared/models/cep_info_model.dart';
import 'package:caveo/shared/models/cnpj_info_model.dart';
import 'package:caveo/shared/models/empresa_model.dart';
import 'package:caveo/shared/screens/forms/empresa/empresa_sucesso.dart';
import 'package:caveo/shared/services/empresa_service.dart';
import 'package:caveo/shared/services/ferramenta_service.dart';
import 'package:caveo/shared/utils/alert_utils.dart';
import 'package:caveo/shared/utils/fieldset.dart';
import 'package:caveo/shared/mixins/form_progress_wizard.dart';
import 'package:caveo/shared/utils/input.dart';
import 'package:caveo/shared/utils/validators.dart';
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';

class EmpresaForm extends StatefulWidget {
  @override
  _EmpresaFormState createState() => _EmpresaFormState();
}

class _EmpresaFormState extends State<EmpresaForm>
    with TickerProviderStateMixin, FormProgressWizard {
  TextEditingController textEditingController;
  TextEditingController addressNumberController;
  TextEditingController addressComplementController;

  String cnpj;
  CNPJInfo cnpjInfo;
  String cep;
  CEPInfo cepInfo;
  String logradouro;
  String numero;
  String bairro;
  String uf;
  String municipio;
  String municipioCodigoIbge;
  String complemento;
  String telefone;

  final cnpjFormatter = MaskTextInputFormatter(
      mask: '##.###.###/####-##', filter: {"#": RegExp(r'[0-9]')});
  final cepFormatter = MaskTextInputFormatter(
      mask: '#####-###', filter: {"#": RegExp(r'[0-9]')});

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
      (context) => _buildFieldCNPJ(context),
      (context) => _buildCNPJDetalhes(context),
      (context) => _buildFieldCEP(context),
      (context) => _buildFieldEndereco(context),
    ];
  }

  @override
  void applyState(Function callback) {
    setState(() {
      callback();
    });
  }

  @override
  void onFormSubmit(BuildContext context) async {
    final service = Provider.of<EmpresaService>(context, listen: false);
    final loadingBar = AlertUtils.notifyLoading(
        title: "Aguarde", message: "Cadastrando cliente");

    Empresa empresa = Empresa.fromJson({});
    print(cnpjInfo.toJson());
    print(cepInfo.toJson());

    empresa.telefone = telefone ?? "";
    empresa.tipoPessoa = 'JURIDICA';
    empresa.importCNPJResult(cnpjInfo);
    empresa.importCEPResult(cepInfo);

    loadingBar..show(context);
    try {
      final response = await service.create(empresa);

      if (response.ok) {
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => EmpresaSucesso()));
      }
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

  @override
  void onStepSubmit(BuildContext context, {int index}) async {
    final ferramentaService =
        Provider.of<FerramentaService>(context, listen: false);

    if (index == 0) {
      final responseCNPJ = await ferramentaService.consultarCNPJ(cnpj);

      setState(() {
        cnpjInfo = responseCNPJ;
      });
    }

    if (index == 2) {
      final responseCEP = await ferramentaService.consultarCEP(cep);

      setState(() {
        cepInfo = responseCEP;
      });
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

  Widget _buildFieldCNPJ(BuildContext context) {
    return FieldSet(
      label: "Precisamos saber sobre a sua empresa",
      child: ClearableInput(
        labelText: "Digite o CNPJ",
        hint: "00.000.000/0000-00",
        controller: textEditingController,
        inputFormatters: [cnpjFormatter],
        validator: (String value) {
          if (value.isEmpty) {
            return "Digite o seu nome";
          }

          if (!Validator.isCNPJ(value)) {
            return "CNPJ inválido";
          }
        },
        onSaved: (String value) async {
          setState(() {
            cnpj = value;
            validResponse = Validator.isCNPJ(value);
          });
        },
      ),
    );
  }

  Widget _buildFieldCEP(BuildContext context) {
    return FieldSet(
      label: "Qual o seu CEP?",
      child: ClearableInput(
        labelText: "",
        hint: "00000-000",
        controller: textEditingController,
        inputFormatters: [cepFormatter],
        validator: (String value) {
          if (value.isEmpty) {
            return "Digite o seu nome";
          }

          if (value.length < 9) {
            return "CEP inválido";
          }
        },
        onSaved: (String value) async {
          setState(() {
            cep = value;
            validResponse = value.length >= 9;
          });
        },
      ),
    );
  }

  Widget _buildFieldEndereco(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: 16),
          child: CEPDetalhes(
            cepInfo: cepInfo,
          ),
        ),
        FieldSet(
          label: "Qual o número?",
          child: ClearableInput(
            labelText: "",
            hint: "",
            controller: addressNumberController,
            validator: (String value) {
              if (value.isEmpty) {
                return "Informe o número";
              }
            },
            onSaved: (String value) async {
              setState(() {
                numero = value;
                validResponse = value.length >= 6;
              });
            },
          ),
        ),
        FieldSet(
          label: "Qual o complemento?",
          child: ClearableInput(
            labelText: "",
            hint: "",
            controller: addressComplementController,
            onSaved: (String value) async {
              setState(() {
                complemento = value;
                validResponse = true;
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
        textEditingController.text = cnpj;
        break;
      case 1:
        validResponse = true;
        textEditingController.text = cep;
        break;
      case 2:
        addressNumberController.text = numero;
        addressComplementController.text = complemento;
        break;
    }
  }

  @override
  void resetForm(BuildContext context) {
    validResponse = true;
    textEditingController.clear();
    FocusScope.of(context).requestFocus(FocusNode());
  }

  @override
  String getFormTitle() {
    return "Cadastro empresa";
  }
}
