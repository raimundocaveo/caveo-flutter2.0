import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';

import '../../../../core/domain/entities/logger_metadata.dart';
import '../../../../features/home/home_factory.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../components/cnpj_detalhes.dart';
import '../../../components/skip_button.dart';
import '../../../mixins/form_progress_wizard.dart';
import '../../../models/cep_info_model.dart';
import '../../../models/cnpj_info_model.dart';
import '../../../models/empresa_model.dart';
import '../../../services/empresa_service.dart';
import '../../../services/ferramenta_service.dart';
import '../../../services/logger/logger_service.dart';
import '../../../utils/fieldset.dart';
import '../../../utils/input.dart';
import '../../../utils/validators.dart';
import 'empresa_sucesso.dart';

class CompanyForm extends StatefulWidget {
  static const String route = '/company_form';

  const CompanyForm({super.key});

  @override
  CompanyFormState createState() => CompanyFormState();
}

class CompanyFormState extends State<CompanyForm>
    with TickerProviderStateMixin, FormProgressWizard {
  late TextEditingController documentoController;
  late TextEditingController nomeResponsavelController;
  late TextEditingController telefoneController;
  late TextEditingController emailController;
  late TextEditingController cepController;
  late TextEditingController numeroController;
  late TextEditingController complementoController;
  late TextEditingController inscricaoMunicipalController;

  String? documento = '';
  String? nomeResponsavel;
  String? telefone;
  String? email;
  String? cep;
  String? numero;
  String? complemento;
  String? inscricaoMunicipal;
  String? erroCnpj;
  bool cepRequired = true;

  late CNPJInfo cnpjInfo;
  late CEPInfo cepInfo;

  final cnpjFormatter = MaskTextInputFormatter(
    mask: '##.###.###/####-##',
    filter: {'#': RegExp(r'[0-9]')},
  );

  final cepFormatter = MaskTextInputFormatter(
    mask: '#####-###',
    filter: {'#': RegExp(r'[0-9]')},
  );

  final phoneFormatter = MaskTextInputFormatter(
    mask: '(##) #########',
    filter: {'#': RegExp(r'[0-9]')},
  );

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

  @override
  Widget build(BuildContext context) {
    return buildFormWizardContainer(context);
  }

  List<Function(BuildContext context)> getDefaultWidgets() {
    final widgets = <Function(BuildContext context)>[
      (context) => _buildDocumentField(context),
      (context) => _buildTelefoneField(context),
    ];

    if (documento != null) {
      return widgets;
    } else {
      widgets.insert(1, (context) => _buildCNPJDetalhes(context));
      widgets.insert(3, (context) => _buildIMField(context));
      return widgets;
    }
  }

  List<Function(BuildContext context)> getCEPMissingWidgets() {
    final defaultPages = getDefaultWidgets();
    defaultPages.insert(
      documento!.length == 11 ? 1 : 2,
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

  Future<bool> validateCEP() async {
    try {
      final ferramentaService = Provider.of<FerramentaService>(
        context,
        listen: false,
      );
      final responseCep = await ferramentaService.consultarCEP(cep!);
      if (!mounted) return false;
      setState(() {
        cepInfo = responseCep;
      });
      return true;
    } on Exception catch (error, stackTrace) {
      LoggerService.error(
        'Erro ao validar CEP',
        error: error,
        metadata: LoggerMetadata(
          resource: 'CompanyForm',
          additionalData: {'action': 'validate_cep'},
          response: {
            'error_message': error.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );

      if (!mounted) return false;
      _showFormErrorDialog(
        context,
        'Erro ao validar CEP',
        'Digite um CEP válido',
      );
      return false;
    }
  }

  @override
  Future<bool> isValidForm({int? index}) async {
    switch (index) {
      case 0:
        erroCnpj = null;
        if (documento!.length == 14) {
          final ferramentaService = Provider.of<FerramentaService>(
            context,
            listen: false,
          );
          final responseCNPJ = await ferramentaService.consultarCNPJ(
            documento!,
          );

          try {
            setState(() {
              cnpjInfo = responseCNPJ;

              cep = responseCNPJ.cep;
              cepController.text = cep!;
            });

            return true;
          } on Error {
            erroCnpj = 'Erro ao consultar CNPJ';
            return false;
          }
        }
        return false;
      case 1:
        if (documento!.length == 11 && cepRequired) {
          return await validateCEP();
        }
        break;
      case 2:
        if (documento!.length == 14 && cepRequired) {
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
    //final loadingBar = AlertUtils.notifyLoading(title: 'Aguarde', message: 'Cadastrando empresa');

    final empresa = Empresa.fromJson({});

    empresa.phone = telefone;
    empresa.personKind = 'JURIDICA';
    empresa.importCNPJResult(cnpjInfo);
    empresa.importCEPResult(cepInfo);
    empresa.number = numero;
    empresa.complement = complemento;
    empresa.documentNumber = documento;
    empresa.municipalRegistration = inscricaoMunicipal;
    empresa.email = email;
    empresa.phone = telefone;
    empresa.opening = cnpjInfo.abertura;

    final service = Provider.of<EmpresaService>(context, listen: false);

    //unawaited(loadingBar.show(context));
    try {
      final response = await service.create(empresa, autoCommit: true);
      if (response.ok) {
        setState(() {
          //   loadingBar.dismiss();
        });
        if (!context.mounted) return;
        await Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const EmpresaSucesso()),
        );
      }
    } on Exception catch (error, stackTrace) {
      debugPrint(error.toString());
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  @override
  Future<void> onStepSubmit(BuildContext context, {int? index}) async {
    final ferramentaService = Provider.of<FerramentaService>(
      context,
      listen: false,
    );
    if (index == 0) {
      if (documento!.length == 14) {
        try {
          if (cnpjInfo.cep!.isNotEmpty) {
            final responseCep = await ferramentaService.consultarCEP(
              cnpjInfo.cep!,
            );
            setState(() {
              cepInfo = responseCep;
            });
          } else {
            cepRequired = true;
          }
        } on Exception catch (error, stackTrace) {
          debugPrint(error.toString());
          debugPrintStack(stackTrace: stackTrace);
          cepRequired = true;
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
            child: Text(
              'Confirme seus dados',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          CNPJDetalhes(cnpjInfo: cnpjInfo),
        ],
      ),
    );
  }

  Widget _buildDocumentField(BuildContext context) {
    return Column(
      children: [
        FieldSet(
          label: 'Precisamos saber sobre a sua empresa',
          child: ClearableInput(
            labelText: 'CNPJ',
            hint: '00.000.000/0000-00',
            inputFormatters: [cnpjFormatter],
            keyboardType: TextInputType.number,
            onCleared: () {
              cnpjFormatter.clear();
            },
            controller: documentoController,
            validator: (String? value) {
              if (value!.isEmpty || value.length < 11) {
                return 'Digite um CNPJ valido';
              }
              if (value.length != 14 && !Validator.isCNPJ(value)) {
                return 'CNPJ inválido';
              }

              if (erroCnpj != null) return erroCnpj;
            },
            onSaved: (String? value) async {
              setState(() {
                documento = cnpjFormatter.unmaskText(value!);
                validResponse = Validator.isCNPJ(value);
              });
            },
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: SkipButton(
            onPressed: () {
              Navigator.pushNamed(context, HomeFactory.route);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCEPField(BuildContext context) {
    return FieldSet(
      label: 'Qual o seu CEP?',
      child: ClearableInput(
        labelText: '',
        keyboardType: TextInputType.number,
        inputFormatters: [cepFormatter],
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
            validResponse = false;
          });
        },
      ),
    );
  }

  Widget _buildTelefoneField(BuildContext context) {
    return FieldSet(
      label: 'Qual o telefone do contato?',
      child: ClearableInput(
        labelText: '',
        hint: '(00) 00000-0000',
        keyboardType: TextInputType.phone,
        onCleared: () {
          phoneFormatter.clear();
        },
        inputFormatters: [phoneFormatter],
        controller: telefoneController,
        validator: (String? value) {
          if (value!.isEmpty) {
            return 'Digite o telefone';
          }

          if (!Validator.isPhoneNumber(value)) {
            return 'Telefone inválido';
          }
        },
        onSaved: (String? value) async {
          setState(() {
            telefone = phoneFormatter.unmaskText(value!);
            validResponse = Validator.isPhoneNumber(value);
          });
        },
      ),
    );
  }

  Widget _buildIMField(BuildContext context) {
    return FieldSet(
      label: 'Qual a Inscrição Municipal?',
      child: ClearableInput(
        labelText: '',
        keyboardType: TextInputType.number,
        controller: inscricaoMunicipalController,
        validator: (String? value) {
          if (value!.isEmpty) {
            return 'Digite o número da inscrição municipal';
          }
        },
        onSaved: (String? value) async {
          setState(() {
            inscricaoMunicipal = value;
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
    return 'Cadastro da Empresa';
  }

  void _showFormErrorDialog(
    BuildContext context,
    String title,
    String content,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).primaryColor,
            ),
            child: Text(
              'OK',
              style: AppFonts.golosTextSemiBold(14, AppColors.white),
            ),
            onPressed: () {
              context.pop();
            },
          ),
        ],
      ),
    );
  }
}
