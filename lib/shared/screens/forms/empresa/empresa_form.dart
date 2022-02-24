import 'package:flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';

import '../../../components/cnpj_detalhes.dart';
import '../../../components/skip_button.dart';
import '../../../mixins/form_progress_wizard.dart';
import '../../../models/cep_info_model.dart';
import '../../../models/cnpj_info_model.dart';
import '../../../models/empresa_model.dart';
import '../../../services/auth_service.dart';
import '../../../services/empresa_service.dart';
import '../../../services/ferramenta_service.dart';
import '../../../services/http_entity_service.dart';
import '../../../utils/alert_utils.dart';
import '../../../utils/app_text_styles.dart';
import '../../../utils/fieldset.dart';
import '../../../utils/input.dart';
import '../../../utils/validators.dart';
import '../../auth/login.dart';
import '../../main_view.dart';
import 'empresa_sucesso.dart';

class EmpresaForm extends StatefulWidget {
  @override
  _EmpresaFormState createState() => _EmpresaFormState();
}

class _EmpresaFormState extends State<EmpresaForm>
    with TickerProviderStateMixin, FormProgressWizard {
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

  bool cepRequired = true;

  CNPJInfo cnpjInfo;
  CEPInfo cepInfo;

  final cpfcnpjFormatter = MaskTextInputFormatter(
      mask: '##############', filter: {'#': RegExp(r'[0-9]')});

  final cepFormatter = MaskTextInputFormatter(
      mask: '#####-###', filter: {'#': RegExp(r'[0-9]')});

  final phoneFormatter = MaskTextInputFormatter(
      mask: '(##) #########', filter: {'#': RegExp(r'[0-9]')});

  final checkChar = RegExp(r'[a-zA-Z]+');
  final checkNum = RegExp(r'[0-9]+');

  @override
  void initState() {
    super.initState();
    documentoController = TextEditingController();
    nomeResponsavelController = TextEditingController();
    telefoneController = TextEditingController();
    emailController = TextEditingController();
    cepController = TextEditingController();
    numeroController = TextEditingController();
    complementoController = TextEditingController();
    inscricaoMunicipalController = TextEditingController();


  }
  Future<void> _checkSession(BuildContext context) async {
    final authService = Provider.of<AuthService>(context, listen: false);
    final auth = await authService.isAuthenticated();
    if(!auth){
      await authService.logout();
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => Login()), (r) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    _checkSession(context);
    return buildFormWizardContainer(context);
  }

  List<Function(BuildContext context)> getDefaultWidgets() {
    List<Function(BuildContext context)> widgets = [
      (context) => _buildDocumentField(context),
      (context) => _buildComplementoField(context),
      (context) => _buildTelefoneField(context),
    ];

    if (documento != null) {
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
      documento?.length == 11 ? 1 : 2,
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
        final ferramentaService =
            Provider.of<FerramentaService>(context, listen: false);
        final responseCep = await ferramentaService.consultarCEP(cep);
        setState(() {
          cepInfo = responseCep;
        });
        return true;
      } catch (e) {
        _showFormErrorDialog(
            context, "Erro ao validar CEP", "Digite um CEP válido");
        return false;
      }
    };

    switch (index) {
      case 0:
        if (documento.length == 14) {
          final ferramentaService =
              Provider.of<FerramentaService>(context, listen: false);
          final responseCNPJ = await ferramentaService.consultarCNPJ(documento);
          setState(() {
            cnpjInfo = responseCNPJ;

            if (responseCNPJ.cep != null) {
              cep = responseCNPJ.cep;
              cepController.text = cep;
            }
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
    Flushbar loadingBar = AlertUtils.notifyLoading(
        title: "Aguarde", message: "Cadastrando empresa");

    Empresa empresa = Empresa.fromJson({});

    empresa.telefone = telefone ?? "";
    empresa.tipoPessoa = 'JURIDICA';
    empresa.importCNPJResult(cnpjInfo);
    empresa.importCEPResult(cepInfo);
    empresa.numero = numero;
    empresa.complemento = complemento;
    empresa.numeroDocumento = documento;
    empresa.inscricaoMunicipal = inscricaoMunicipal;
    empresa.email = email;
    empresa.telefone = telefone;

    final service = Provider.of<EmpresaService>(context, listen: false);

    loadingBar..show(context);
    try {
      HttpEntityResponse response =
          await service.create(empresa, autoCommit: true);
      if (response.ok) {
        setState(() {
          loadingBar.dismiss();
        });
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) => EmpresaSucesso()));
      }
    } catch (e) {
      print(e);
      loadingBar.dismiss();
      notifyFailure(context, "Não foi possível cadastrar a empresa");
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
      if (documento.length == 14) {
        try {
          if (cnpjInfo.cep != null && cnpjInfo.cep.isNotEmpty) {
            final responseCep =
                await ferramentaService.consultarCEP(cnpjInfo.cep);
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
    return Column(
      children: [
        FieldSet(
          label: "Precisamos saber sobre a sua empresa",
          child: ClearableInput(
            labelText: "Digite o CNPJ",
            hint: "00.000.000/0000-00",
            inputFormatters: [cpfcnpjFormatter],
            keyboardType: TextInputType.number,
            onCleared: () {
              cpfcnpjFormatter.clear();
            },
            onChange: () {
              if (cpfcnpjFormatter.getUnmaskedText().length > 11) {
                cpfcnpjFormatter.updateMask(
                    mask: '##.###.###/####-##',
                    filter: {"#": RegExp(r'[0-9]')});
              } else {
                cpfcnpjFormatter.updateMask(mask: '###.###.###-###');
              }
            },
            controller: documentoController,
            validator: (String value) {
              if (value.isEmpty || value.length < 11) {
                return "Digite um CPF ou CNPJ valido";
              }
              if (value.length != 14 &&
                  !Validator.isCNPJ(value) &&
                  !Validator.isCPF(value)) {
                return "CNPJ inválido";
              }
              if (value.length != 11 &&
                  !Validator.isCPF(value) &&
                  !Validator.isCNPJ(value)) {
                return "CPF inválido";
              }
            },
            onSaved: (String value) async {
              setState(() {
                documento = cpfcnpjFormatter.unmaskText(value);
                validResponse =
                    Validator.isCNPJ(value) || Validator.isCPF(value);
              });
            },
          ),
        ),
        Align(
            alignment: Alignment.centerRight,
            child: SkipButton(onPressed: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (context) => MainView()));
            })),
      ],
    );
  }

  Widget _buildCEPField(BuildContext context) {
    return FieldSet(
      label: "Qual o seu CEP?",
      child: ClearableInput(
        labelText: "",
        keyboardType: TextInputType.number,
        inputFormatters: [cepFormatter],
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
            child: Text(cepInfo?.toReadableAddress() ?? '...'),
          ),
          Text(
            "Digite o número",
            textAlign: TextAlign.left,
              style: TextStyles.titleLogin,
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
            style: TextStyles.titleLogin,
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
      label: "Qual o e-mail de contato?",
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
      label: "Qual o telefone do contato?",
      child: ClearableInput(
        labelText: "",
        hint: "(00) 00000-0000",
        keyboardType: TextInputType.phone,
        onCleared: () {
          phoneFormatter.clear();
        },
        inputFormatters: [phoneFormatter],
        controller: telefoneController,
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
            telefone = phoneFormatter.unmaskText(value);
            validResponse = Validator.isPhoneNumber(value);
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
    return "Cadastro da Empresa";
  }

  _showFormErrorDialog(BuildContext context, String title, String content) {
    return showDialog(
        context: context,
        builder: (context) => AlertDialog(
              title: Text(title),
              content: Text(content),
              actions: [
                TextButton(
                  style: TextButton.styleFrom(
                      primary: Theme.of(context).primaryColor),
                  child: Text('OK', style: TextStyles.labelLightButton,),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                )
              ],
            ));
  }
}
