import 'package:caveo/shared/components/cnpj_detalhes.dart';
import 'package:caveo/shared/models/cep_info_model.dart';
import 'package:caveo/shared/models/cliente_model.dart';
import 'package:caveo/shared/models/cnpj_info_model.dart';
import 'package:caveo/shared/repositories/query_parameters.dart';
import 'package:caveo/shared/services/cliente_service.dart';
import 'package:caveo/shared/services/ferramenta_service.dart';
import 'package:caveo/shared/services/http_entity_service.dart';
import 'package:caveo/shared/utils/alert_utils.dart';
import 'package:caveo/shared/utils/fieldset.dart';
import 'package:caveo/shared/mixins/form_progress_wizard.dart';
import 'package:caveo/shared/utils/input.dart';
import 'package:caveo/shared/utils/validators.dart';
import 'package:flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';

//TODO : Refatorar isso

class ClienteForm extends StatefulWidget {
  @override
  _ClienteFormState createState() => _ClienteFormState();
}

class _ClienteFormState extends State<ClienteForm> with TickerProviderStateMixin, FormProgressWizard {
  TextEditingController documentoController;
  TextEditingController nomeResponsavelController;
  TextEditingController telefoneController;
  TextEditingController emailController;
  TextEditingController cepController;
  TextEditingController numeroController;
  TextEditingController complementoController;
  TextEditingController inscricaoMunicipalController;

  String documento;
  String nomeResponsavel;
  String telefone;
  String email;
  String cep;
  String numero;
  String complemento;
  String inscricaoMunicipal;

  bool cepRequired = false;

  CNPJInfo cnpjInfo;
  CEPInfo cepInfo;

  final cpfcnpjFormatter = MaskTextInputFormatter(mask: '###.###.###-###', filter: {"#": RegExp(r'[0-9]')});

  final cepFormatter = MaskTextInputFormatter(mask: '#####-###', filter: {"#": RegExp(r'[0-9]')});

  final phoneFormatter = MaskTextInputFormatter(mask: '(##) ##########', filter: {"#": RegExp(r'[0-9]')});

  final checkChar = new RegExp(r'[a-zA-Z]+');
  final checkNum = new RegExp(r'[0-9]+');

  @override
  void initState() {
    super.initState();
    documentoController = new TextEditingController();
    nomeResponsavelController = new TextEditingController();
    telefoneController = new TextEditingController();
    emailController = new TextEditingController();
    cepController = new TextEditingController();
    numeroController = new TextEditingController();
    complementoController = new TextEditingController();
    inscricaoMunicipalController = new TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return buildFormWizardContainer(context);
  }

  List<Function(BuildContext context)> getDefaultWidgets() {
    List<Function(BuildContext context)> widgets = [
      (context) => _buildDocumentField(context),
      (context) => _buildComplementoField(context),
      (context) => _buildNomeField(context),
      (context) => _buildEmailField(context),
      (context) => _buildTelefoneField(context),
    ];

    if (documento != null && documento.length == 11) {
      return widgets;
    } else {
      widgets.insert(
        1,
        (context) => _buildCNPJDetalhes(context),
      );
      widgets.insert(
        3,
        (context) => _buildIMField(context),
      );
      return widgets;
    }
  }

  List<Function(BuildContext context)> getCEPMissingWidgets() {
    List<Function(BuildContext context)> defaultPages = getDefaultWidgets();
    defaultPages.insert(
      documento.length == 11 ? 1 : 2,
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
    Function validateCEP = () async {
      try {
        final ferramentaService = Provider.of<FerramentaService>(context, listen: false);
        final responseCep = await ferramentaService.consultarCEP(cep);
        setState(() {
          cepInfo = responseCep;
        });
        return true;
      } catch (e) {
        _showFormErrorDialog(context, "Erro ao validar CEP", "Digite um CEP válido");
        return false;
      }
    };

    switch (index) {
      case 0:
        if (documento.length == 14) {
          final ferramentaService = Provider.of<FerramentaService>(context, listen: false);
          final responseCNPJ = await ferramentaService.consultarCNPJ(documento);
          setState(() {
            cnpjInfo = responseCNPJ;
          });
        }
        return true;
      case 1:
        if (documento.length == 11 && cepRequired) {
          return await validateCEP();
        }
        break;
      case 2:
        if (documento.length == 14 && cepRequired) {
          return await validateCEP();
        }
        break;
      default:
        return validResponse;
    }
    return validResponse;
  }

  @override
  void applyState(Function callback) {
    setState(() {
      callback();
    });
  }

  @override
  void onFormSubmit(BuildContext context) async {
    Flushbar loadingBar = AlertUtils.notifyLoading(title: "Aguarde", message: "Cadastrando cliente");

    Cliente cliente = new Cliente();

    if (documento.length == 14) {
      cliente.importCNPJResult(cnpjInfo);
      cliente.financeiroNome = nomeResponsavel;
      cliente.financeiroEmail = email;
      cliente.financeiroTelefone = telefone;
    } else {
      cliente.nome = nomeResponsavel;
      cliente.email = email;
      cliente.telefone = telefone;
    }
    cliente.tipoPessoa = (documento.length == 11 ? "FISICA" : "JURIDICA");
    cliente.importCEPResult(cepInfo);
    cliente.numeroDocumento = documento;
    cliente.numero = numero;
    cliente.complemento = complemento;
    cliente.inscricaoMunicipal = inscricaoMunicipal;

    final service = Provider.of<ClienteService>(context, listen: false);

    loadingBar..show(context);
    try {
      HttpEntityResponse response = await service.create(cliente, autoCommit: true);
      Map<String, dynamic> filterParams = {};
      QueryParameters params = QueryParameters(params: filterParams);
      if (response.ok) {
        setState(() {
          loadingBar.dismiss();
        });
        // notifySuccess(context);
        service.refresh(params: params);
        await Future.delayed(Duration(seconds: 1));

        Navigator.pop(context);
      }
    } catch (e) {
      print(e);
      loadingBar.dismiss();
      notifyFailure(context, "Não foi possível cadastrar o cliente");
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
    final ferramentaService = Provider.of<FerramentaService>(context, listen: false);
    if (index == 0) {
      if (documento.length == 14) {
        try {
          if (cnpjInfo.cep != null && cnpjInfo.cep.isNotEmpty) {
            final responseCep = await ferramentaService.consultarCEP(cnpjInfo.cep);
            setState(() {
              cepInfo = responseCep;
            });
          } else {
            cepRequired = true;
          }
        } catch (e) {
          print(e.toString());
        }
      } else {
        cepRequired = true;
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
            child: Text("Confirme seus dados", style: Theme.of(context).textTheme.headline6.copyWith(fontWeight: FontWeight.bold)),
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
        keyboardType: TextInputType.number,
        onCleared: () {
          cpfcnpjFormatter.clear();
        },
        onChange: () {
          if (cpfcnpjFormatter.getUnmaskedText().length > 11) {
            cpfcnpjFormatter.updateMask(mask: '##.###.###/####-##', filter: {"#": RegExp(r'[0-9]')});
          } else {
            cpfcnpjFormatter.updateMask(mask: '###.###.###-###');
          }
        },
        controller: documentoController,
        validator: (String value) {
          if (value.isEmpty || value.length < 11) {
            return "Digite um CPF ou CNPJ valido";
          }
          if (value.length != 14 && !Validator.isCNPJ(value) && !Validator.isCPF(value)) {
            return "CNPJ inválido";
          }
          if (value.length != 11 && !Validator.isCPF(value) && !Validator.isCNPJ(value)) {
            return "CPF inválido";
          }
        },
        onSaved: (String value) async {
          setState(() {
            documento = cpfcnpjFormatter.unmaskText(value);
            validResponse = Validator.isCNPJ(value) || Validator.isCPF(value);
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
        keyboardType: TextInputType.number,
        onCleared: () {
          cepController.clear();
          cepFormatter.clear();
        },
        controller: cepController,
        validator: (String value) {
          if (value.isEmpty || value.length < 8) {
            return "Digite um CEP válido";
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

  Widget _buildComplementoField(BuildContext context) {
    return FieldSet(
      label: "Complete os dados do endereço",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0),
            child: Text(cepInfo.toReadableAddress()),
          ),
          Text(
            "Digite o número",
            textAlign: TextAlign.left,
            style: Theme.of(context).textTheme.headline6.copyWith(fontWeight: FontWeight.bold),
          ),
          ClearableInput(
            labelText: "",
            onCleared: () {
              numeroController.clear();
            },
            controller: numeroController,
            onSaved: (String value) async {
              setState(() {
                numero = value;
                validResponse = numero.isNotEmpty;
              });
            },
          ),
          SizedBox(height: 24.0),
          Text(
            "Digite o complemento",
            textAlign: TextAlign.left,
            style: Theme.of(context).textTheme.headline6.copyWith(fontWeight: FontWeight.bold),
          ),
          ClearableInput(
            onCleared: () {
              complementoController.clear();
            },
            labelText: "",
            controller: complementoController,
            onSaved: (String value) async {
              setState(() {
                complemento = value;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildEmailField(BuildContext context) {
    return FieldSet(
      label: "Qual o email do contato financeiro?",
      child: ClearableInput(
        labelText: "",
        hint: "nome@email.com",
        keyboardType: TextInputType.emailAddress,
        controller: emailController,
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
      label: "Qual o telefone do contato financeiro?",
      child: ClearableInput(
        labelText: "",
        hint: "(00) 0000.0000",
        onCleared: () {
          phoneFormatter.clear();
        },
        inputFormatters: [phoneFormatter],
        controller: telefoneController,
        keyboardType: TextInputType.phone,
        validator: (String value) {
          if (value.isEmpty) {
            return "Digite o telefone";
          }

          // if (!Validator.isPhoneNumber(value)) {
          //   return "Telefone inválido";
          // }
        },
        onSaved: (String value) async {
          setState(() {
            telefone = phoneFormatter.unmaskText(value);
            // validResponse = Validator.isPhoneNumber(value);
            validResponse = true;
          });
        },
      ),
    );
  }

  Widget _buildNomeField(BuildContext context) {
    return FieldSet(
      label: "Qual o nome do contato financeiro?",
      child: ClearableInput(
        labelText: "",
        hint: "nome completo",
        controller: nomeResponsavelController,
        validator: (String value) {
          if (value.isEmpty) {
            return "Digite o nome do contato financeiro";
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

  Widget _buildIMField(BuildContext context) {
    return FieldSet(
      label: "Qual a Inscrição Municipal?",
      child: ClearableInput(
        labelText: "",
        keyboardType: TextInputType.number,
        controller: inscricaoMunicipalController,
        validator: (String value) {
          if (value.isEmpty) {
            return "Digite o número da inscrição municipal";
          }
        },
        onSaved: (String value) async {
          setState(() {
            inscricaoMunicipal = value;
          });
        },
      ),
    );
  }

  @override
  void initializeForm(BuildContext context, {int index}) {}

  @override
  void resetForm(BuildContext context) {
    FocusScope.of(context).requestFocus(FocusNode());
  }

  @override
  String getFormTitle() {
    return "Cadastro de cliente";
  }

  _showFormErrorDialog(BuildContext context, String title, String content) {
    return showDialog(
        context: context,
        builder: (context) => AlertDialog(
              title: Text(title),
              content: Text(content),
              actions: [
                TextButton(
                  style: TextButton.styleFrom(primary: Theme.of(context).primaryColor),
                  child: Text('OK'),
                  // color: Theme.of(context).primaryColor,
                  onPressed: () {
                    Navigator.pop(context);
                  },
                )
              ],
            ));
  }
}
