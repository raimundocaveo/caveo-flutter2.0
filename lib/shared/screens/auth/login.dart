import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:provider/provider.dart';

import '../../../features/subscription/subscription_view_controller.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/event_trigger.dart';
import '../../../support/utils/local_auth_manager.dart';
import '../../../support/utils/localize.dart';
import '../../components/gradient_button.dart';
import '../../services/auth_service.dart';
import '../../services/storage_service.dart';
import '../../utils/input.dart';
import '../../utils/launch_url.dart';
import '../../utils/validators.dart';
import '../home/main_view.dart';
import 'reset-password.dart';

class Login extends StatefulWidget {
  static const String route = '/login';

  const Login({super.key});

  @override
  LoginState createState() => LoginState();
}

class LoginState extends State<Login> {
  String? email;
  String? password;
  bool loginProgress = false;
  final l10n = Localize.instance.l10n;

  final _formKey = GlobalKey<FormState>();
  final _recoveryFormKey = GlobalKey<FormState>();

  TextEditingController recoveryController = TextEditingController();
  TextEditingController emailFieldController = TextEditingController();
  TextEditingController passwordFieldController = TextEditingController();

  Widget get _selectButtonLabel {
    if (loginProgress) {
      return FittedBox(
        child: SpinKitThreeBounce(
          size: 30,
          color: Colors.white.withAlpha(100),
        ),
      );
    } else {
      return const Text('Entrar', style: ApplicationTypography.labelLightButton);
    }
  }

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 1), () => _verifyCredentialsSaved());
  }

  Future<void> _loginWithBiometry() async {
    if (await LocalAuthManager.instance.authenticate()) {
      emailFieldController.text = email!;
      passwordFieldController.text = password!;

      await _login();
    }
  }

  Future<void> sendPropertiesUserMixpanel() async {
    final authService = Provider.of<AuthService>(context, listen: false);
    final userData = await authService.myself();
    String? company;

    if (userData.enterprises != null) {
      company = userData.enterprises?.first.name;
    }

    await EventTrigger.triggerEvent(event: Event.login, name: userData.name, email: userData.email, company: company);
  }

  Future<void> _verifyCredentialsSaved() async {
    final storageService = StorageService();

    email = await storageService.getSecureValue(key: 'email');
    password = await storageService.getSecureValue(key: 'password');

    if (password != null) {
      _showDialogBiometry();
    }
  }

  void _showDialogBiometry() {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (_) {
        return AlertDialog(
          content: Text(
            l10n.quickAccess,
            style: ApplicationTypography.poppinsSemiBoldDarkGray(18),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                l10n.cancel,
                style: ApplicationTypography.poppinsRegularDarkGray(13),
              ),
            ),
            TextButton(
              onPressed: _loginWithBiometry,
              child: Text(
                l10n.login,
                style: ApplicationTypography.poppinsRegularDarkGray(16),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        backgroundColor: ApplicationColors.backgroundColor,
      ),
      body: Stack(
        children: [
          const Image(
            image: AssetImage('assets/login.png'),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.0),
                ),
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    SingleChildScrollView(
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Acesse sua conta', style: ApplicationTypography.titleLogin),
                            const SizedBox(height: 32),
                            ClearableInput(
                              labelText: 'Email',
                              controller: emailFieldController,
                              onSaved: (String? val) {
                                email = val!.trim();
                              },
                              validator: (String? val) {
                                if (val!.isEmpty) {
                                  return 'Digite o email';
                                }
                              },
                            ),
                            const SizedBox(height: 24),
                            PasswordInput(
                              hint: 'Senha',
                              controller: passwordFieldController,
                              onChange: (String? val) {
                                password = val!.trim();
                              },
                              validator: (String? val) {
                                if (val!.isEmpty) {
                                  return 'Digite a senha';
                                }
                              },
                            ),
                            Align(
                              alignment: Alignment.topRight,
                              child: TextButton(
                                onPressed: _showPasswordRecoveryDialog,
                                child: const Text(
                                  'Esqueceu sua senha?',
                                  style: ApplicationTypography.labelDestaque,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            GradientButton(
                              borderRadius: BorderRadius.circular(32),
                              startColor: Theme.of(context).primaryColor,
                              endColor: Theme.of(context).colorScheme.secondary,
                              onPressed: () => _login(),
                              child: _selectButtonLabel,
                            ),
                            const SizedBox(height: 24),
                            Align(
                              child: SafeArea(
                                child: Text.rich(
                                  TextSpan(
                                    text: l10n.loginNewAroundHereLabel,
                                    style: ApplicationTypography.segoeSemiBold(
                                      16,
                                      ApplicationColors.lightGrey01,
                                    ),
                                    children: [
                                      WidgetSpan(
                                        child: InkWell(
                                          onTap: _didTapRegister,
                                          child: Text(
                                            l10n.loginRegisterInputTitle,
                                            style: ApplicationTypography.labelDestaque,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  ]),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _didTapRegister() {
    final plataform = Platform.isAndroid ? 'android' : 'ios';
    final url = '${Constants.pathCaveoAdmin}/cadastro?utm_source=aplicativo&utm_medium=$plataform&utm_content=login';
    EventTrigger.triggerEvent(event: Event.acessou_fluxo_cadastro);
    LaunchUrl.launchInBrowser(url);
  }

  Future _login() async {
    if (!loginProgress && _formKey.currentState!.validate()) {
      setState(() {
        loginProgress = true;
      });
      _formKey.currentState!.save();
      final authService = Provider.of<AuthService>(context, listen: false);

      try {
        await authService.login(email!, password!).then((res) {
          if (res.statusCode == 200) {
            if (res.data['resetPassword'] == true) {
              Navigator.pushAndRemoveUntil(
                  context, MaterialPageRoute(builder: (context) => const ResetPassword()), (r) => false);
            } else {
              sendPropertiesUserMixpanel();
              Navigator.pushAndRemoveUntil(
                  context, MaterialPageRoute(builder: (context) => const MainView()), (r) => false);
            }
          }
        });
      } on DioError catch (error) {
        final isSubscriptionActive = error.response!.data['isSubscriptionActive'];

        if (isSubscriptionActive == false) {
          await Navigator.pushNamedAndRemoveUntil(context, SubscriptionViewController.route, ModalRoute.withName('/'));
          setState(() {
            loginProgress = false;
          });
          return;
        }
        await authService.verifyEmail(email!).then((res) {
          if (res) {
            _showUserDontExist();
          } else {
            _showLoginErrorDialog();
          }
        });
      }

      setState(() {
        loginProgress = false;
      });
    }
  }

  void _showPasswordRecoveryDialog() {
    final l10n = Localize.instance.l10n;

    EventTrigger.triggerEvent(event: Event.visualizou_recuperar_senha);
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Form(
          key: _recoveryFormKey,
          child: AlertDialog(
            title: const Text('Recuperar senha', style: ApplicationTypography.titleLogin),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 16.0),
                ClearableInput(
                  onCleared: () {
                    recoveryController.clear();
                  },
                  labelText: 'Digite seu email',
                  controller: recoveryController,
                  validator: (String? value) {
                    if (value!.isEmpty) {
                      return 'Digite o email';
                    }
                    if (!Validator.isEmail(value.trim())) {
                      return 'Email inválido';
                    }
                  },
                )
              ],
            ),
            actions: <Widget>[
              TextButton(
                style: TextButton.styleFrom(foregroundColor: Colors.black),
                child: const Text('CANCELAR', style: ApplicationTypography.cardButtonLabelText),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
              TextButton(
                style: TextButton.styleFrom(foregroundColor: Colors.black),
                child: const Text('OK', style: ApplicationTypography.labelTextinput),
                onPressed: () {
                  if (_recoveryFormKey.currentState?.validate() == true) {
                    final authService = Provider.of<AuthService>(context, listen: false);
                    _recoveryFormKey.currentState?.save();
                    authService.passwordReset(recoveryController.text.trim()).then((hasEmail) {
                      Navigator.of(context).pop();

                      if (hasEmail) {
                        showDefaultDialog(
                          headTitle: l10n.almostThereTitle,
                          content: l10n.successPasswordRecoveryError,
                        );
                      } else {
                        showDefaultDialog(
                          headTitle: l10n.thereWasSomeMistakeTitle,
                          content: l10n.failurePasswordRecoveryError,
                        );
                      }
                    });
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future _showLoginErrorDialog() {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            'Dados de login incorretos',
            style: ApplicationTypography.titleLogin,
          ),
          content: const Text(
            'Verifique se o nome de usuário e senha estão corretos',
            style: ApplicationTypography.labelTextinput,
          ),
          actions: [
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).primaryColor,
              ),
              child: const Text(
                'OK',
                style: ApplicationTypography.labelDestaque,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
            )
          ],
        );
      },
    );
  }

  Future _showUserDontExist() {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            'Atenção',
            style: ApplicationTypography.titleLogin,
          ),
          content: const Text(
            'Não foi possível encontrar sua conta da Caveo. Cadastre-se',
            style: ApplicationTypography.labelTextinput,
          ),
          actions: [
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: ApplicationColors.baseBlue01,
              ),
              child: const Text(
                'OK',
                style: ApplicationTypography.labelDestaque,
              ),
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
