import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';

import '../../../../support/styles/application_typography.dart';
import '../../../../support/utils/event_trigger.dart';
import '../../../components/cnpj_detalhes.dart';
import '../../../mixins/form_progress_wizard.dart';
import '../../../models/cep_info_model.dart';
import '../../../models/cliente_model.dart';
import '../../../models/cnpj_info_model.dart';
import '../../../repositories/query_parameters.dart';
import '../../../services/cliente_service.dart';
import '../../../services/ferramenta_service.dart';
import '../../../utils/alert_utils.dart';
import '../../../utils/fieldset.dart';
import '../../../utils/input.dart';
import '../../../utils/validators.dart';

//TODO : Refatorar isso

class ClienteForm extends StatefulWidget {
  @override
  _ClienteFormState createState() => _ClienteFormState();
}

class _ClienteFormState extends State<ClienteForm> with TickerProviderStateMixin, FormProgressWizard {
  TextEditingController documentoController;
  TextEditingController nomeResponsavelController;
  TextEditingController telefoneController;
  TextEditingController financialEmailController;
  TextEditingController cepController;
  TextEditingController numeroController;
  TextEditingController complementoController;
  TextEditingController inscricaoMunicipalController;

  String documento;
  String nomeResponsavel;
  String telefone;
  String financialEmail;
  String cep;
  String numero;
  String complemento;
  String inscricaoMunicipal;

  bool cepRequired = false;

  CNPJInfo cnpjInfo;
  CEPInfo cepInfo;

  final cnpjFormatter = MaskTextInputFormatter(mask: '##.###.###/####-##', filter: {'#': RegExp(r'[0-9]')});

  final cepFormatter = MaskTextInputFormatter(mask: '#####-###', filter: {'#': RegExp(r'[0-9]')});

  final phoneFormatter = MaskTextInputFormatter(mask: '(##) ##########', filter: {'#': RegExp(r'[0-9]')});

  final checkChar = RegExp(r'[a-zA-Z]+');
  final checkNum = RegExp(r'[0-9]+');

  @override
  void initState() {
    super.initState();
    documentoController = TextEditingController();
    nomeResponsavelController = TextEditingController();
    telefoneController = TextEditingController();
    financialEmailController = TextEditingController();
    cepController = TextEditingController();
    numeroController = TextEditingController();
    complementoController = TextEditingController();
    inscricaoMunicipalController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return buildFormWizardContainer(context);
  }

  List<Function(BuildContext context)> getDefaultWidgets() {
    final widgets = <Function(BuildContext context)>[
      (context) => _buildDocumentField(context),
      (context) => _buildComplementoField(context),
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
    final defaultPages = getDefaultWidgets();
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
    final Function validateCEP = () async {
      try {
        final ferramentaService = Provider.of<FerramentaService>(context, listen: false);
        final responseCep = await ferramentaService.consultarCEP(cep);
        setState(() {
          cepInfo = responseCep;
        });
        return true;
      } catch (e) {
        _showFormErrorDialog(context, 'Erro ao validar CEP', 'Digite um CEP válido');
        return false;
      }
    };

    switch (index) {
      case 0:
        if (documento.length == 14) {
          final ferramentaService = Provider.of<FerramentaService>(context, listen: false);
          final responseCNPJ = await ferramentaService.consultarCNPJ(documento);
          if (!responseCNPJ.isAtivo) {
            return false;
          }
          setState(() {
            cnpjInfo = responseCNPJ;
          });
        } else {
          return validResponse;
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
  Future<void> onFormSubmit(BuildContext context) async {
    final loadingBar = AlertUtils.notifyLoading(title: 'Aguarde', message: 'Cadastrando cliente');

    final cliente = Cliente();

    cliente.importCNPJResult(cnpjInfo);
    cliente.financialName = nomeResponsavel;
    cliente.financialEmail = financialEmail;
    cliente.financialPhone = telefone;
    cliente.phone = telefone;
    cliente.personKind = 'JURIDICA';
    cliente.importCEPResult(cepInfo);
    cliente.documentNumber = documento;
    cliente.number = numero;
    cliente.complement = complemento;
    cliente.municipalRegistration = inscricaoMunicipal;

    final service = Provider.of<ClienteService>(context, listen: false);

    unawaited(loadingBar.show(context));
    try {
      final response = await service.create(cliente, autoCommit: true);
      final filterParams = <String, dynamic>{};
      final params = QueryParameters(params: filterParams);
      if (response.ok) {
        setState(() {
          loadingBar.dismiss();
        });
        service.refresh(params: params);
        await EventTrigger.triggerEvent(event: Event.cadastrou_cliente);
        await Future.delayed(const Duration(seconds: 1));
        Navigator.pop(context);
      }
    } catch (e) {
      print(e);
      await loadingBar.dismiss();
      notifyFailure(context, 'Não foi possível cadastrar o cliente');
    }
  }

  notifyFailure(BuildContext context, String message) {
    AlertUtils.notify(
      context: context,
      title: 'Erro',
      message: message,
      color: Theme.of(context).errorColor,
      icon: Icons.error,
      iconColor: Theme.of(context).errorColor,
    );
  }

  notifySuccess(BuildContext context) {
    AlertUtils.notify(
      context: context,
      message: 'Cliente cadastrado.',
      color: Theme.of(context).primaryColor,
      icon: Icons.check,
      iconColor: Theme.of(context).primaryColor,
    );
  }

  @override
  Future<void> onStepSubmit(BuildContext context, {int index}) async {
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
            padding: const EdgeInsets.only(bottom: 16),
            child: Text('Confirme seus dados',
                style: Theme.of(context).textTheme.headline6.copyWith(fontWeight: FontWeight.bold)),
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
      label: 'Cadastre seu cliente, clínica ou hospital',
      child: ClearableInput(
        labelText: 'CNPJ',
        hint: '00.000.000/0000-00',
        inputFormatters: [cnpjFormatter],
        keyboardType: TextInputType.number,
        onCleared: () {
          cnpjFormatter.clear();
        },
        controller: documentoController,
        validator: (String value) {
          if (value.isEmpty || value.length < 11) {
            return 'Digite um CNPJ valido';
          }
          if (value.length != 14 && !Validator.isCNPJ(value)) {
            return 'CNPJ inválido';
          }
        },
        onSaved: (String value) async {
          setState(() {
            documento = cnpjFormatter.unmaskText(value);
            validResponse = Validator.isCNPJ(value);
          });
        },
      ),
    );
  }

  Widget _buildCEPField(BuildContext context) {
    return FieldSet(
      label: 'Digite o CEP do cliente',
      child: ClearableInput(
        labelText: '',
        inputFormatters: [cepFormatter],
        keyboardType: TextInputType.number,
        onCleared: () {
          cepController.clear();
          cepFormatter.clear();
        },
        controller: cepController,
        validator: (String value) {
          if (value.isEmpty || value.length < 8) {
            return 'Digite um CEP válido';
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
      label: 'Complete os dados do endereço',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0),
            child: Text(cepInfo.toReadableAddress()),
          ),
          const Text('Digite o número', textAlign: TextAlign.left, style: ApplicationTypography.titleLogin),
          ClearableInput(
            labelText: '',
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
          const SizedBox(height: 24.0),
          const Text('Digite o complemento', textAlign: TextAlign.left, style: ApplicationTypography.titleLogin),
          ClearableInput(
            onCleared: () {
              complementoController.clear();
            },
            labelText: '',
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
      label: 'Qual o email do contato financeiro?',
      child: ClearableInput(
        labelText: '',
        hint: 'nome@email.com',
        keyboardType: TextInputType.emailAddress,
        controller: financialEmailController,
        validator: (String value) {
          if (value.isEmpty) {
            return 'Digite o email';
          }

          if (!Validator.isEmail(value.trim())) {
            return 'Email inválido';
          }
        },
        onSaved: (String value) async {
          setState(() {
            financialEmail = value.trim();
            validResponse = Validator.isEmail(financialEmail);
          });
        },
      ),
    );
  }

  Widget _buildTelefoneField(BuildContext context) {
    return FieldSet(
      label: 'Qual o telefone do contato financeiro?',
      child: ClearableInput(
        labelText: '',
        hint: '(00) 00000-0000',
        onCleared: () {
          phoneFormatter.clear();
        },
        inputFormatters: [phoneFormatter],
        controller: telefoneController,
        keyboardType: TextInputType.phone,
        validator: (String value) {
          if (value.isEmpty) {
            return 'Digite o telefone';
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
      label: 'Qual o nome do contato financeiro?',
      child: ClearableInput(
        labelText: '',
        hint: 'nome completo',
        controller: nomeResponsavelController,
        validator: (String value) {
          if (value.isEmpty) {
            return 'Digite o nome do contato financeiro';
          }
        },
        onSaved: (String value) {
          setState(() {
            nomeResponsavel = value;
          });
        },
      ),
    );
  }

  Widget _buildIMField(BuildContext context) {
    return FieldSet(
      label: 'Qual a Inscrição Municipal?',
      child: ClearableInput(
        labelText: 'Não obrigatório',
        keyboardType: TextInputType.number,
        controller: inscricaoMunicipalController,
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
    return 'Cadastro de cliente';
  }

  void _showFormErrorDialog(BuildContext context, String title, String content) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            style: TextButton.styleFrom(primary: Theme.of(context).primaryColor),
            child: const Text('OK'),
            // color: Theme.of(context).primaryColor,
            onPressed: () {
              Navigator.pop(context);
            },
          )
        ],
      ),
    );
  }
}
