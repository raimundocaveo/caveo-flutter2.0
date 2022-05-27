import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:provider/provider.dart';

import '../../../support/styles/colors/application_colors.dart';
import '../../components/gradient_button.dart';
import '../../services/auth_service.dart';
import '../../utils/app_text_styles.dart';
import '../../utils/input.dart';
import '../../utils/validators.dart';
import '../home/main_view.dart';
import 'reset-password.dart';

class Login extends StatefulWidget {
  @override
  LoginState createState() => LoginState();
}

class LoginState extends State<Login> {
  @override
  void initState() {
    super.initState();
  }

  final _formKey = GlobalKey<FormState>();
  final _recoveryFormKey = GlobalKey<FormState>();
  bool loginProgress = false;
  TextEditingController emailFieldController = TextEditingController();
  TextEditingController passwordFieldController = TextEditingController();
  TextEditingController recoveryController = TextEditingController();

  String username;
  String password;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: ApplicationColors.backgroundColor,
        elevation: 0,
      ),
      body: Stack(
        children: [
          const Image(
            image: AssetImage('assets/login.png'),
          ),
          _buildFormLayout(context),
        ],
      ),
    );
  }

  Widget _buildFormLayout(BuildContext context) {
    return Column(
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
                      const Text('Acesse sua conta', style: TextStyles.titleLogin),
                      const SizedBox(height: 32),
                      _buildUsernameField(),
                      const SizedBox(height: 24),
                      _buildPasswordField(),
                      Align(
                        alignment: Alignment.topRight,
                        child: TextButton(
                          child: const Text('Esqueceu sua senha?', style: TextStyles.labelDestaque),
                          onPressed: () {
                            _showPasswordRecoveryDialog(context);
                          },
                        ),
                      ),
                      const SizedBox(height: 10),
                      _buildLoginButton(context),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              )
            ]),
          ),
        ),
      ],
    );
  }

  void _showPasswordRecoveryDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Form(
          key: _recoveryFormKey,
          child: AlertDialog(
            title: const Text('Recuperar senha', style: TextStyles.titleLogin),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Um email será enviado com o link de recuperação de senha.', style: TextStyles.label6sp),
                const SizedBox(height: 16.0),
                ClearableInput(
                  onCleared: () {
                    recoveryController.clear();
                  },
                  labelText: 'Digite seu email',
                  controller: recoveryController,
                  validator: (String value) {
                    if (value.isEmpty) {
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
                style: TextButton.styleFrom(primary: Colors.black),
                child: const Text('CANCELAR', style: TextStyles.cardButtonLabelText),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
              TextButton(
                style: TextButton.styleFrom(primary: Colors.black),
                child: const Text('OK', style: TextStyles.labelTextinput),
                onPressed: () async {
                  if (_recoveryFormKey.currentState.validate() == true) {
                    final authService = Provider.of<AuthService>(context, listen: false);
                    _recoveryFormKey.currentState.save();
                    await authService.passwordReset(recoveryController.text.trim()).then((value) {
                      if (value != null) {
                        Navigator.of(context).pop();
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

  GradientButton _buildLoginButton(BuildContext context) {
    return GradientButton(
      borderRadius: BorderRadius.circular(32.0),
      child: loginProgress
          ? FittedBox(
              child: SpinKitThreeBounce(
                size: 30,
                color: Colors.white.withAlpha(100),
              ),
            )
          : const Text('Entrar', style: TextStyles.labelLightButton),
      startColor: Theme.of(context).primaryColor,
      endColor: Theme.of(context).colorScheme.secondary,
      onPressed: () async {
        await _login(context);
      },
    );
  }

  ClearableInput _buildUsernameField() {
    return ClearableInput(
      labelText: 'Email',
      controller: emailFieldController,
      onSaved: (String val) {
        username = val.trim();
      },
      validator: (String val) {
        if (val.isEmpty) {
          return 'Digite o email';
        }
      },
    );
  }

  PasswordInput _buildPasswordField() {
    return PasswordInput(
      hint: 'Senha',
      controller: passwordFieldController,
      onChange: (String val) {
        password = val.trim();
      },
      validator: (String val) {
        if (val.isEmpty) {
          return 'Digite a senha';
        }
      },
    );
  }

  Future _login(BuildContext context) async {
    if (!loginProgress && _formKey.currentState.validate()) {
      setState(() {
        loginProgress = true;
      });
      _formKey.currentState.save();
      var authService = Provider.of<AuthService>(context, listen: false);

      try {
        await authService.login(username, password).then((res) {
          if (res.statusCode == 200) {
            if (res.data['reset_pass'] == true) {
              Navigator.pushAndRemoveUntil(
                  context, MaterialPageRoute(builder: (context) => ResetPassword()), (r) => false);
            } else {
              Navigator.pushAndRemoveUntil(
                  context, MaterialPageRoute(builder: (context) => const MainView()), (r) => false);
            }
          }
        });
      } on Exception catch (_) {
        await authService.verifyEmail(username).then((res) {
          if (res) {
            _showUserDontExist(context);
          } else {
            _showLoginErrorDialog(context);
          }
        });
      }

      setState(() {
        loginProgress = false;
      });
    }
  }

  Future _showLoginErrorDialog(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          'Dados de login incorretos',
          style: TextStyles.titleLogin,
        ),
        content: const Text(
          'Verifique se o nome de usuário e senha estão corretos',
          style: TextStyles.labelTextinput,
        ),
        actions: [
          TextButton(
            style: TextButton.styleFrom(
              primary: Theme.of(context).primaryColor,
            ),
            child: const Text(
              'OK',
              style: TextStyles.labelDestaque,
            ),
            onPressed: () {
              Navigator.pop(context);
            },
          )
        ],
      ),
    );
  }

  Future _showUserDontExist(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          'Atenção',
          style: TextStyles.titleLogin,
        ),
        content: const Text(
          'Não foi possível encontrar sua conta da Caveo. Cadastre-se',
          style: TextStyles.labelTextinput,
        ),
        actions: [
          TextButton(
            style: TextButton.styleFrom(
              primary: Theme.of(context).errorColor,
            ),
            child: const Text(
              'OK',
              style: TextStyles.labelDestaque,
            ),
            onPressed: () {
              Navigator.pop(context);
            },
          )
        ],
      ),
    );
  }
}
