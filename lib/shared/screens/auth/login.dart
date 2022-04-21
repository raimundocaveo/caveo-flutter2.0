import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:provider/provider.dart';

import '../../components/gradient_button.dart';
import '../../services/auth_service.dart';
import '../../utils/app_text_styles.dart';
import '../../utils/input.dart';
import '../../utils/validators.dart';
import '../forms/registro/registro_form.dart';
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
        backgroundColor: const Color(0xffF9F9FA),
        elevation: 0,
        iconTheme: IconThemeData(color: Theme.of(context).textTheme.bodyText1.color),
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
            padding: const EdgeInsets.only(
                left: 24.0, right: 24.0, top: 16.0, bottom: 16.0),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SingleChildScrollView(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Acesse sua conta',style: TextStyles.titleLogin,),
                          const SizedBox(height: 32.0),
                          _buildUsernameField(),
                          const SizedBox(height: 24.0),
                          _buildPasswordField(),
                          _buildForgotPasswordButton(),
                          _buildLoginButton(context),
                          _buildRegisterButton()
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

  Align _buildForgotPasswordButton() {
    return Align(
      alignment: Alignment.topRight,
      child: TextButton(
        child: Text('Esqueceu sua senha?', style: TextStyles.labelDestaque),
        onPressed: () {
          _showPasswordRecoveryDialog(context);
        },
      ),
    );
  }

  void _showPasswordRecoveryDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Form(
          key: _recoveryFormKey,
          child: AlertDialog(
            title:  Text('Recuperar senha', style: TextStyles.titleLogin,),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                 Text(
                    'Um email será enviado com o link de recuperação de senha.', style: TextStyles.label6sp),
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
                child:  Text('CANCELAR', style: TextStyles.cardButtonLabelText),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
              TextButton(
                style: TextButton.styleFrom(primary: Colors.black),
                child:  Text('OK', style: TextStyles.labelTextinput),
                onPressed: () async {
                  if (_recoveryFormKey.currentState.validate() == true) {
                    final authService = Provider.of<AuthService>(context, listen: false);
                    _recoveryFormKey.currentState.save();
                    //TODO : Verificar API
                     await authService.passwordReset(recoveryController.text.trim()).then((value) {
                       if(value != null){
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

  Widget _buildRegisterButton() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Ainda não tem cadastro?', style: TextStyles.subtitle2),
        TextButton(
          child: Text('Cadastre-se', style: TextStyles.labelDestaque),
          onPressed: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => RegistroForm()));
          },
        )
      ],
    );
  }

  GradientButton _buildLoginButton(BuildContext context) {
    return GradientButton(
      borderRadius: BorderRadius.circular(32.0),
      child: loginProgress
          ? FittedBox(
              child: SpinKitThreeBounce(
                  size: 30, color: Colors.white.withAlpha(100)),
            )
          : Text('Entrar', style: TextStyles.labelLightButton),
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
                  context,
                  MaterialPageRoute(builder: (context) => ResetPassword()),
                  (r) => false);
            } else {
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const MainView()),
                  (r) => false);
            }
          }
        });
      } catch (e) {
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
//TODO : Componentizar
  _showLoginErrorDialog(BuildContext context) {
    return showDialog(
        context: context,
        builder: (context) => AlertDialog(
              title:  Text('Dados de login incorretos', style: TextStyles.titleLogin,),
              content:
                  Text('Verifique se o nome de usuário e senha estão corretos', style: TextStyles.labelTextinput,),
              actions: [
                TextButton(
                  style: TextButton.styleFrom(
                    primary: Theme
                        .of(context)
                        .primaryColor,
                  ),
                  child: Text('OK', style: TextStyles.labelDestaque,),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                )
              ],
            ));
  }

  _showUserDontExist(BuildContext context) {
    return showDialog(
        context: context,
        builder: (context) =>
            AlertDialog(
              title: Text('Atenção', style: TextStyles.titleLogin,),
              content:
              Text('Não foi possível encontrar sua conta da Caveo. Cadastre-se', style: TextStyles.labelTextinput,),
              actions: [
                TextButton(
                  style: TextButton.styleFrom(
                    primary: Theme
                        .of(context)
                        .errorColor,
                  ),
                  child:  Text('OK', style: TextStyles.labelDestaque,),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                )
              ],
            ));
  }
}
