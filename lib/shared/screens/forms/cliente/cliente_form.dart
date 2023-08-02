import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';

import '../../../../features/client_flow/select_client/select_client_view_controller.dart';
import '../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/event_trigger.dart';
import '../../../../support/utils/localize.dart';
import '../../../components/cnpj_detalhes.dart';
import '../../../components/toast.dart';
import '../../../mixins/form_progress_wizard.dart';
import '../../../models/cep_info_model.dart';
import '../../../models/cliente_model.dart';
import '../../../models/cnpj_info_model.dart';
import '../../../services/cliente_service.dart';
import '../../../services/ferramenta_service.dart';
import '../../../utils/cnpj.dart';
import '../../../utils/fieldset.dart';
import '../../../utils/input.dart';
import '../../../utils/validators.dart';

class ClienteForm extends StatefulWidget {
  static const String route = '/client_form';

  final String? documentCompany;
  final bool isJuridicalPerson;

  const ClienteForm({super.key, required this.isJuridicalPerson, this.documentCompany});

  @override
  _ClienteFormState createState() => _ClienteFormState();
}

class _ClienteFormState extends State<ClienteForm> with TickerProviderStateMixin, FormProgressWizard {
  late TextEditingController documentoController;
  late TextEditingController nomeResponsavelController;
  late TextEditingController telefoneController;
  late TextEditingController emailController;
  late TextEditingController cepController;
  late TextEditingController numeroController;
  late TextEditingController complementoController;
  late TextEditingController inscricaoMunicipalController;
  String documento = '';
  String? nomeResponsavel;
  String? telefone;
  String? email;
  String? cep;
  String? numero;
  String? complemento;
  String? inscricaoMunicipal;

  bool cepRequired = false;
  bool hasCompany = false;

  late CNPJInfo cnpjInfo;
  late CEPInfo cepInfo;

  final l10n = Localize.instance.l10n;

  final cpfFormatter = MaskTextInputFormatter(mask: Constants.cpfMask, filter: {'0': RegExp(r'[0-9]')});
  final cepFormatter = MaskTextInputFormatter(mask: Constants.zipCodeMask, filter: {'0': RegExp(r'[0-9]')});
  final cnpjFormatter = MaskTextInputFormatter(mask: Constants.cnpjMask, filter: {'0': RegExp(r'[0-9]')});
  final phoneFormatter = MaskTextInputFormatter(mask: Constants.phoneNumberMask, filter: {'0': RegExp(r'[0-9]')});

  @override
  void initState() {
    documentoController = TextEditingController();
    nomeResponsavelController = TextEditingController();
    telefoneController = TextEditingController();
    emailController = TextEditingController();
    cepController = TextEditingController();
    numeroController = TextEditingController();
    complementoController = TextEditingController();
    inscricaoMunicipalController = TextEditingController();
    if (widget.documentCompany?.isNotEmpty ?? false) {
      documentoController.text = CNPJ.format(widget.documentCompany ?? '') ?? '';
      documento = widget.documentCompany ?? '';
      final ferramentaService = Provider.of<FerramentaService>(context, listen: false);

      ferramentaService.consultarCNPJ(widget.documentCompany ?? '').then((companyInfo) {
        if (companyInfo.cnpj == null) {
          showDefaultBottomSheet(
            height: 440,
            title: companyInfo.nome ?? '',
            iconPath: Constants.icRedClosePath,
            message: l10n.alertTryAgainLaterTitle,
            cancelButtonLabel: l10n.closeLabel,
            onTapCancelButton: Navigator.of(context).pop,
          );
        } else {
          setState(() {
            cnpjInfo = companyInfo;
            numeroController.text = cnpjInfo.numero ?? '';

            cepInfo = CEPInfo(
              cep: cnpjInfo.cep,
              bairro: cnpjInfo.bairro,
              uf: cnpjInfo.uf,
              nomeLocalidade: cnpjInfo.municipio,
              nomeLogradouro: cnpjInfo.logradouro,
            );

            hasCompany = true;
          });
        }
      });
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return buildFormWizardContainer(context);
  }

  List<Function(BuildContext context)>? getDefaultWidgets() {
    var widgets = <Function(BuildContext context)>[];
    if (hasCompany) {
      widgets = <Function(BuildContext context)>[
        (_) => _buildComplementoField,
        (_) => _buildNomeField,
        (_) => _buildEmailField,
        (_) => _buildTelefoneField,
      ];
    } else {
      widgets = <Function(BuildContext context)>[
        (_) => _personTypeSelection,
        (_) => _buildComplementoField,
        (_) => _buildNomeField,
        (_) => _buildEmailField,
        (_) => _buildTelefoneField,
      ];
    }
    if (documento.length == 11) {
      return widgets;
    } else {
      if (hasCompany) {
        widgets.insert(0, (_) => _buildCNPJDetalhes);
      } else {
        widgets.insert(1, (_) => _buildCNPJDetalhes);
      }
      return widgets;
    }
  }

  List<Function(BuildContext context)> getCEPMissingWidgets() {
    final defaultPages = getDefaultWidgets();

    defaultPages!.insert(
      documento.length == 11 ? 1 : 2,
      (_) => _buildCEPField,
    );

    return defaultPages;
  }

  @override
  List<Function(BuildContext context)>? getFormWizardWidgets() {
    if (cepRequired) {
      return getCEPMissingWidgets();
    } else {
      return getDefaultWidgets();
    }
  }

  @override
  Future<bool> isValidForm({int? index}) async {
    Future<bool> validateCEP() async {
      try {
        if (cep!.isEmpty) return false;

        final ferramentaService = Provider.of<FerramentaService>(context, listen: false);
        final responseCep = await ferramentaService.consultarCEP(cep!);
        setState(() {
          cepInfo = responseCep;
        });
        return true;
      } on Exception catch (_) {
        await _showFormErrorDialog('Erro ao validar CEP', 'Digite um CEP válido');
        return false;
      }
    }

    switch (index) {
      case 0:
        if (!hasCompany) {
          if (documento.length == 14) {
            final ferramentaService = Provider.of<FerramentaService>(context, listen: false);
            final responseCNPJ = await ferramentaService.consultarCNPJ(documento);

            if (responseCNPJ.cnpj == null) {
              showDefaultBottomSheet(
                height: 440,
                title: responseCNPJ.nome ?? '',
                iconPath: Constants.icRedClosePath,
                message: l10n.alertTryAgainLaterTitle,
                cancelButtonLabel: l10n.closeLabel,
                onTapCancelButton: Navigator.of(context).pop,
              );

              return false;
            }

            if (!responseCNPJ.isAtivo) {
              showDefaultBottomSheet(
                height: 440,
                title: responseCNPJ.nome ?? '',
                iconPath: Constants.icRedClosePath,
                message: l10n.alertTryAgainLaterTitle,
                cancelButtonLabel: l10n.closeLabel,
                onTapCancelButton: Navigator.of(context).pop,
              );

              return false;
            }
            setState(() {
              cnpjInfo = responseCNPJ;
            });
          }
        }
        return validResponse;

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
  Future<void> onFormSubmit(BuildContext context) async {
    final cliente = Cliente();
    final service = Provider.of<ClienteService>(context, listen: false);

    if (documento.length == 14) {
      cliente.importCNPJResult(cnpjInfo);
      cliente.financialName = nomeResponsavel;
      cliente.financialEmail = email;
      cliente.financialPhone = telefone;
      cliente.municipalRegistration = inscricaoMunicipal;
      cliente.opening = cnpjInfo.abertura;
    } else {
      cliente.name = nomeResponsavel;
      cliente.email = email;
      cliente.financialEmail = email;
      cliente.financialPhone = telefone;
    }
    cliente.personKind = (documento.length == 11 ? 'FISICA' : 'JURIDICA');
    cliente.importCEPResult(cepInfo);
    cliente.documentNumber = documento;
    cliente.number = numero;
    cliente.complement = complemento;
    cliente.municipalRegistration = inscricaoMunicipal;

    try {
      final response = await service.create(cliente, autoCommit: true);

      if (response.ok) {
        await EventTrigger.triggerEvent(event: Event.cadastrou_cliente);

        ScaffoldMessenger.of(context).showSnackBar(
          ToastAlerts.successMessage(message: 'Cliente registrado com sucesso'),
        );

        Navigator.popUntil(context, ModalRoute.withName(SelectClientViewController.route));
      }
    } on Exception catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
        ToastAlerts.failureMessage(message: 'Não foi possível cadastrar o cliente'),
      );
    }
  }

  @override
  Future<void> onStepSubmit(BuildContext context, {int? index}) async {
    final toolService = Provider.of<FerramentaService>(context, listen: false);

    if (index == 0) {
      if (documento.length == 14) {
        try {
          if (cnpjInfo.cep!.isNotEmpty) {
            final responseCep = await toolService.consultarCEP(cnpjInfo.cep!);

            if (responseCep.cep == null) {
              setState(() {
                cepInfo = CEPInfo(
                  cep: cnpjInfo.cep,
                  bairro: cnpjInfo.bairro,
                  uf: cnpjInfo.uf,
                  nomeLocalidade: cnpjInfo.municipio,
                  nomeLogradouro: cnpjInfo.logradouro,
                );

                numero = cnpjInfo.numero;
                numeroController.text = numero ?? '';
              });
            } else {
              setState(() {
                cepInfo = responseCep;
              });
            }
          } else {
            cepRequired = true;
          }
        } on Exception catch (error) {
          showDefaultBottomSheet(
            height: 440,
            title: l10n.alertTryAgainLaterTitle,
            iconPath: Constants.icRedClosePath,
            message: error.toString(),
            cancelButtonLabel: l10n.closeLabel,
            onTapCancelButton: Navigator.of(context).pop,
          );
        }
      } else {
        cepRequired = true;
      }
    }
  }

  Widget get _buildCNPJDetalhes {
    validResponse = true;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(
              'Confirme seus dados',
              style: AppFonts.golosTextSemiBold(18, AppColors.darkGrey),
            ),
          ),
          CNPJDetalhes(cnpjInfo: cnpjInfo)
        ],
      ),
    );
  }

  Widget get _personTypeSelection {
    if (widget.isJuridicalPerson) return _cnpjInputField;

    return _cpfInputField;
  }

  Widget get _cpfInputField {
    return FieldSet(
      label: 'Cadastre seu cliente pessoa física',
      child: ClearableInput(
        labelText: 'CPF',
        hint: Constants.cpfMask,
        onCleared: cpfFormatter.clear,
        inputFormatters: [cpfFormatter],
        controller: documentoController,
        keyboardType: TextInputType.number,
        validator: (String? value) {
          if (value!.isEmpty || value.length < 11) {
            return 'Digite um CPF válido';
          }
          if (value.length != 11 && !Validator.isCPF(value)) {
            return 'CPF inválido';
          }
        },
        onSaved: (String? value) {
          setState(() {
            documento = cpfFormatter.unmaskText(value!);
            validResponse = Validator.isCPF(value);
          });
        },
      ),
    );
  }

  Widget get _cnpjInputField {
    return FieldSet(
      label: 'Cadastre seu cliente pessoa jurídica',
      child: ClearableInput(
        labelText: 'CNPJ',
        hint: Constants.cnpjMask,
        inputFormatters: [cnpjFormatter],
        keyboardType: TextInputType.number,
        onCleared: cnpjFormatter.clear,
        controller: documentoController,
        validator: (String? value) {
          if (value!.isEmpty) {
            return 'Digite CNPJ válido';
          }
          if (value.length != 14 && !Validator.isCNPJ(value)) {
            return 'CNPJ inválido';
          }
        },
        onSaved: (String? value) {
          setState(() {
            documento = cnpjFormatter.unmaskText(value!);
            validResponse = Validator.isCNPJ(value);
          });
        },
      ),
    );
  }

  Widget get _buildCEPField {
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
        validator: (String? value) {
          if (value!.isEmpty || value.length < 8) {
            return 'Digite um CEP válido';
          }
        },
        onSaved: (String? value) async {
          setState(() {
            cep = value;
            validResponse = cep!.isNotEmpty;
          });
        },
      ),
    );
  }

  Widget get _buildComplementoField {
    return FieldSet(
      label: 'Complete os dados do endereço',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0),
            child: Text(cepInfo.toReadableAddress()),
          ),
          Text(
            'Digite o número',
            textAlign: TextAlign.left,
            style: AppFonts.golosTextSemiBold(18, AppColors.darkGrey),
          ),
          ClearableInput(
            labelText: '',
            length: 10,
            showMaxLimit: true,
            onCleared: numeroController.clear,
            keyboardType: TextInputType.number,
            controller: numeroController,
            validator: (String? value) {
              if (value!.isEmpty) {
                return 'Informe o número';
              }
            },
            onSaved: (String? value) {
              setState(() {
                numero = value;
                validResponse = value?.isNotEmpty ?? false;
              });
            },
          ),
          const SizedBox(height: 24),
          Text(
            'Digite o complemento',
            textAlign: TextAlign.left,
            style: AppFonts.golosTextSemiBold(18, AppColors.darkGrey),
          ),
          ClearableInput(
            labelText: '',
            length: 30,
            showMaxLimit: true,
            onCleared: complementoController.clear,
            controller: complementoController,
            onSaved: (String? value) async {
              setState(() {
                complemento = value!;
              });
            },
          ),
        ],
      ),
    );
  }

  String get _labelEmailField {
    if (widget.isJuridicalPerson) return 'Qual o email do contato financeiro?';

    return 'Qual email do cliente?';
  }

  Widget get _buildEmailField {
    return FieldSet(
      label: _labelEmailField,
      child: ClearableInput(
        labelText: '',
        hint: 'nome@email.com',
        keyboardType: TextInputType.emailAddress,
        controller: emailController,
        validator: (String? value) {
          if (value!.isEmpty) {
            return 'Digite o email';
          }

          if (!Validator.isEmail(value)) {
            return 'Email inválido';
          }
        },
        onSaved: (String? value) async {
          setState(() {
            email = value!.trim();
            validResponse = Validator.isEmail(email!);
          });
        },
      ),
    );
  }

  String get _labelPhoneNumberField {
    if (widget.isJuridicalPerson) return 'Qual o telefone do contato financeiro?';

    return 'Qual telefone do cliente?';
  }

  Widget get _buildTelefoneField {
    return FieldSet(
      label: _labelPhoneNumberField,
      child: ClearableInput(
        labelText: '',
        hint: Constants.phoneNumberMask,
        onCleared: phoneFormatter.clear,
        inputFormatters: [phoneFormatter],
        controller: telefoneController,
        keyboardType: TextInputType.phone,
        validator: (String? value) {
          if (value!.isEmpty) {
            return 'Digite o telefone';
          }
          if (!Validator.isPhoneNumber(phoneFormatter.unmaskText(value))) {
            return 'Telefone inválido';
          }
        },
        onSaved: (String? value) async {
          setState(() {
            telefone = phoneFormatter.unmaskText(value!);
            validResponse = Validator.isPhoneNumber(telefone!);
          });
        },
      ),
    );
  }

  String get _labelNameField {
    if (widget.isJuridicalPerson) return 'Qual o nome do contato financeiro?';

    return 'Qual o nome do cliente?';
  }

  Widget get _buildNomeField {
    return FieldSet(
      label: _labelNameField,
      child: ClearableInput(
        labelText: '',
        hint: 'nome completo',
        controller: nomeResponsavelController,
        validator: (String? value) {
          if (value!.isEmpty) {
            return 'Digite o nome do contato financeiro';
          }
        },
        onSaved: (String? value) async {
          setState(() {
            nomeResponsavel = value!.trim();
            validResponse = nomeResponsavel!.isNotEmpty;
          });
        },
      ),
    );
  }

  @override
  void initializeForm(BuildContext context, {int? index}) {}

  @override
  void resetForm(BuildContext context) {
    FocusScope.of(context).requestFocus(FocusNode());
  }

  @override
  String getFormTitle() {
    return 'Cadastro de cliente';
  }

  Future _showFormErrorDialog(String title, String content) {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(title),
          content: Text(content),
          actions: [
            TextButton(
              style: TextButton.styleFrom(foregroundColor: Theme.of(context).primaryColor),
              child: const Text('OK'),
              onPressed: () {
                Navigator.pop(context);
              },
            )
          ],
        );
      },
    );
  }
}
