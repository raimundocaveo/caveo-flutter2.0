import 'package:caveo/shared/components/gradient_button.dart';
import 'package:caveo/shared/screens/forms/registro/registro_form.dart';
import 'package:caveo/shared/screens/main_view.dart';
import 'package:caveo/shared/services/auth_service.dart';
import 'package:caveo/shared/utils/input.dart';
import 'package:caveo/shared/utils/validators.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:provider/provider.dart';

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
  bool loginProgress = false;
  TextEditingController emailFieldController = TextEditingController();
  TextEditingController passwordFieldController = TextEditingController();
  TextEditingController recoveryController = TextEditingController();
  final _recoveryFormKey = GlobalKey<FormState>();

  String username, password;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).backgroundColor,
        elevation: 0,
        iconTheme:
            IconThemeData(color: Theme.of(context).textTheme.bodyText1.color),
      ),
      body: Stack(
        children: [
          Image(
            image: AssetImage("assets/login.png"),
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
                          Text(
                            "Acesse sua conta",
                            style: Theme.of(context).textTheme.headline6,
                          ),
                          SizedBox(height: 32.0),
                          _buildUsernameField(),
                          SizedBox(height: 24.0),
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
      child: FlatButton(
        child: Text("Esqueceu sua senha?"),
        onPressed: () {
          _showPasswordRecoveryDialog(context);
        },
      ),
    );
  }

  _showPasswordRecoveryDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Form(
          child: AlertDialog(
            title: Text("Recuperar senha"),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                    "Um email será enviado com o link de recuperação de senha."),
                SizedBox(height: 16.0),
                ClearableInput(
                  onCleared: () {
                    recoveryController.clear();
                  },
                  labelText: "Digite seu email",
                  controller: recoveryController,
                  validator: (String value) {
                    if (value.isEmpty) {
                      return "Digite o email";
                    }
                    if (!Validator.isEmail(value)) {
                      return "Email inválido";
                    }
                  },
                )
              ],
            ),
            actions: <Widget>[
              FlatButton(
                child: Text("CANCELAR"),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
              FlatButton(
                child: Text("OK"),
                onPressed: () async {
                  Navigator.of(context).pop();
                  _recoveryFormKey.currentState.save();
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
        Text("Ainda não tem cadastro?"),
        FlatButton(
          child: Text("Cadastre-se"),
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
          : Text("Entrar",
              style: Theme.of(context)
                  .textTheme
                  .bodyText2
                  .copyWith(color: Colors.white)),
      startColor: Theme.of(context).primaryColor,
      endColor: Theme.of(context).accentColor,
      onPressed: () async {
        await _login(context);
      },
    );
  }

  ClearableInput _buildUsernameField() {
    return ClearableInput(
      labelText: "Email",
      controller: emailFieldController,
      onSaved: (String val) {
        username = val;
      },
      validator: (String val) {
        if (val.isEmpty) {
          return "Digite o email";
        }
      },
    );
  }

  PasswordInput _buildPasswordField() {
    return PasswordInput(
      hint: "Senha",
      controller: passwordFieldController,
      onChange: (String val) {
        password = val;
      },
      validator: (String val) {
        if (val.isEmpty) {
          return "Digite a senha";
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
      print("$username and $password");
      final authService = Provider.of<AuthService>(context, listen: false);

      try {
        Response response = await authService.login(username, password);
        if (response.statusCode == 200) {
          Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => MainView()),
              (r) => false);
        }
      } catch (e) {
        _showLoginErrorDialog(context);
        print(e);
      }
      setState(() {
        loginProgress = false;
      });
    }
  }

  _showLoginErrorDialog(BuildContext context) {
    return showDialog(
        context: context,
        builder: (context) => AlertDialog(
              title: Text("Dados de login incorretos"),
              content:
                  Text("Verifique se o nome de usuário e senha estão corretos"),
              actions: [
                RaisedButton(
                  child: Text('OK'),
                  color: Theme.of(context).primaryColor,
                  onPressed: () {
                    Navigator.pop(context);
                  },
                )
              ],
            ));
  }
}
