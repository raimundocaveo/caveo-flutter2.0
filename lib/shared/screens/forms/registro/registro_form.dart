import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';

import '../../../../support/styles/application_typography.dart';
import '../../../components/terms_of_use_page.dart';
import '../../../mixins/form_progress_wizard.dart';
import '../../../models/usuario_model.dart';
import '../../../services/auth_service.dart';
import '../../../utils/alert_utils.dart';
import '../../../utils/crm.dart';
import '../../../utils/fieldset.dart';
import '../../../utils/input.dart';
import '../../../utils/validators.dart';
import 'registro_sucesso.dart';

class RegistroForm extends StatefulWidget {
  @override
  _RegistroFormState createState() => _RegistroFormState();
}

class _RegistroFormState extends State<RegistroForm> with TickerProviderStateMixin, FormProgressWizard {
  TextEditingController textEditingController;
  TextEditingController passwordController;
  TextEditingController passwordConfirmationController;
  bool checkedTerms = false;

  String nome;
  String email;
  String senha;
  String confirmaSenha;
  String rg;
  String crm;
  String cpf;

  final cpfFormatter = MaskTextInputFormatter(mask: '###.###.###-##', filter: {'#': RegExp(r'[0-9]')});
  final checkChar = RegExp(r'[a-zA-Z]+');
  final checkNum = RegExp(r'[0-9]+');

  @override
  void initState() {
    super.initState();
    textEditingController = TextEditingController();
    passwordController = TextEditingController();
    passwordConfirmationController = TextEditingController();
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
      (context) => _buildFieldCRM(context),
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
  Future<void> onFormSubmit(BuildContext context) async {
    var loadingBar = AlertUtils.notifyLoading(title: 'Aguarde', message: 'Criando conta');

    final authService = Provider.of<AuthService>(context, listen: false);
    final data = Usuario.fromJson({
      'first_name': nome,
      'email': email,
      'password': senha,
      'profile': {'crm': crm.toUpperCase(), 'numero_documento': cpf},
    });

    loadingBar.show(context);

    try {
      await authService.register(data);
      await authService.login(email, senha);
      await Navigator.pushAndRemoveUntil(
          context, MaterialPageRoute(builder: (context) => RegistroSucesso(nome: nome)), (r) => r.isFirst);
      notifySuccess(context);
    } catch (e) {
      notifyFailure(context);
    } finally {
      await loadingBar.dismiss();
    }
  }

  notifyFailure(BuildContext context) {
    AlertUtils.notify(
      context: context,
      title: 'Erro',
      message: 'Não foi possível realizar o seu cadastro.',
      color: Theme.of(context).errorColor,
      icon: Icons.error,
      iconColor: Theme.of(context).errorColor,
    );
  }

  notifySuccess(BuildContext context) {
    AlertUtils.notify(
      context: context,
      message: 'Conta criada.',
      color: Theme.of(context).primaryColor,
      icon: Icons.check,
      iconColor: Theme.of(context).primaryColor,
    );
  }

  @override
  void onStepSubmit(BuildContext context, {int index}) {
    setState(() {
      validResponse = false;
    });
  }

  Widget _buildFieldName(BuildContext context) {
    return FieldSet(
      label: 'Qual é o seu nome completo?',
      child: ClearableInput(
        labelText: '',
        hint: 'Seu nome',
        controller: textEditingController,
        validator: (String val) {
          if (val.isEmpty) {
            return 'Digite o seu nome';
          }
        },
        onSaved: (String value) async {
          setState(() {
            nome = value;
            validResponse = value.isNotEmpty;
          });
        },
      ),
    );
  }

  Widget _buildFieldCPF(BuildContext context) {
    return FieldSet(
      label: 'Digite seu CPF',
      child: ClearableInput(
        labelText: '',
        hint: '000.000.000-00',
        inputFormatters: [cpfFormatter],
        controller: textEditingController,
        validator: (String value) {
          if (value.isEmpty) {
            return 'Digite o seu CPF';
          }

          if (!Validator.isCPF(value)) {
            return 'CPF inválido';
          }
        },
        onSaved: (String value) async {
          setState(() {
            cpf = value;
            validResponse = Validator.isCPF(value);
          });
        },
      ),
    );
  }

  Widget _buildFieldRG(BuildContext context) {
    return FieldSet(
        label: 'Digite seu RG',
        child: Column(children: [
          ClearableInput(
            labelText: '',
            hint: '00.000.000-0',
            controller: textEditingController,
            validator: (String value) {
              if (value.isEmpty) {
                return 'Digite o seu RG';
              }
            },
            onSaved: (String value) async {
              setState(() {
                rg = value;
                validResponse = value.isNotEmpty;
              });
            },
          ),
          const HelpBalloon(
              title: 'Por que preciso dizer meu RG?',
              content: 'Como somos um servico de contabilidade, precisamos confirmar o seu RG e CPF'),
        ]));
  }

  Widget _buildFieldCRM(BuildContext context) {
    return FieldSet(
        label: 'Digite seu CRM',
        child: Column(children: [
          ClearableInput(
            labelText: '',
            hint: '0000UF',
            controller: textEditingController,
            validator: (String value) {
              if (value.isEmpty) {
                return 'Digite o seu CRM';
              }
              return Crm.messageValidator(value);
            },
            onSaved: (String value) async {
              setState(() {
                crm = value;
                validResponse = Validator.isCRM(value);
              });
            },
          ),
          const HelpBalloon(
              title: 'Por que preciso dizer meu CRM?',
              content: 'Como somos um servico de contabilidade, precisamos confirmar seu CRM'),
        ]));
  }

  Widget _buildFieldEmail(BuildContext context) {
    return FieldSet(
      label: 'Digite seu e-mail',
      child: TextFormField(
        onSaved: (String emailForm) async {
          if (validResponse) {
            setState(() {
              email = emailForm.trim();
            });
          }
        },
        onChanged: (String emailForm) async {
          validResponse = false;
          if (Validator.isEmail(emailForm.trim())) {
            await Validator.isEmailExist(emailForm.trim(), context).then((value) {
              validResponse = value;
              setState(() {
                email = emailForm.trim();
              });
            });
          }
        },
        validator: (String value) {
          if (value.isEmpty) {
            return 'Digite o seu e-mail';
          }
          if (!Validator.isEmail(value.trim())) {
            return 'E-mail inválido';
          }
          if (!validResponse) {
            return 'E-mail em uso';
          }
        },
        controller: textEditingController,
        style: ApplicationTypography.labelTextinput,
        cursorColor: Theme.of(context).primaryColor,
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.only(top: -5),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Theme.of(context).primaryColor),
          ),
          border: const UnderlineInputBorder(
            borderSide: BorderSide(color: Color(0xff999999)),
          ),
          errorBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Theme.of(context).errorColor),
          ),
          focusedErrorBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Theme.of(context).errorColor),
          ),
          hintText: 'seuemail@email.com',
          labelText: '',
        ),
      ),
    );
  }

  Widget _buildTerms() {
    return FormField<bool>(
      builder: (state) {
        return Column(
          children: <Widget>[
            Row(
              children: <Widget>[
                Checkbox(
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    value: checkedTerms,
                    onChanged: (value) {
                      setState(() {
                        checkedTerms = value;
                      });
                    }),
                RichText(
                  text: TextSpan(
                    children: [
                      const TextSpan(
                        style: ApplicationTypography.labelTerms,
                        text: 'Li e aceito os ',
                      ),
                      TextSpan(
                          style: ApplicationTypography.labelDestaque,
                          text: 'termos de uso',
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const TermsOfUsePage()));
                            }),
                    ],
                  ),
                ),
              ],
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Text(
                  state.errorText ?? '',
                  textAlign: TextAlign.left,
                  style: ApplicationTypography.errorStyle,
                ),
              ),
            ),
          ],
        );
      },
      validator: (_) {
        if (!checkedTerms) {
          return 'Obrigatório';
        } else {
          return null;
        }
      },
    );
  }

  Widget _buildFieldSenha(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          children: [
            FieldSet(
              label: 'Digite sua senha para este aplicativo',
              child: PasswordInput(
                hint: '',
                controller: passwordController,
                validator: (String value) {
                  if (value.isEmpty) {
                    return 'Informe uma senha';
                  }

                  if (value?.length < 6) {
                    return 'Informe uma senha com mais de 6 digitos';
                  }
                },
                onChange: (String value) async {
                  setState(() {
                    senha = value;
                    validResponse = value?.length >= 6 && checkedTerms;
                  });
                },
              ),
            ),
            FieldSet(
              label: 'Confirme a senha',
              child: PasswordInput(
                hint: '',
                controller: passwordConfirmationController,
                validator: (String value) {
                  if (value.isEmpty) {
                    return 'Informe uma senha';
                  }
                  if (value?.length < 6) {
                    return 'Informe uma senha com mais de 6 digitos';
                  }
                  if (value != senha) {
                    return 'As senhas não conferem';
                  }
                },
                onChange: (String value) async {
                  setState(() {
                    confirmaSenha = value;
                    validResponse = value?.length >= 6 && (senha == confirmaSenha) && checkedTerms;
                  });
                },
              ),
            )
          ],
        ),
        _buildTerms(),
      ],
    );
  }

  @override
  void initializeForm(BuildContext context, {int index}) {
    switch (index) {
      case 0:
        textEditingController.text = nome;
        break;
      case 2:
        textEditingController.text = crm;
        break;
      case 4:
        passwordController.text = senha;
        passwordConfirmationController.text = confirmaSenha;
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
    return 'Cadastro';
  }
}
