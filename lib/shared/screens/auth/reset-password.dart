import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:provider/provider.dart';

import '../../components/gradient_button.dart';
import '../../services/auth_service.dart';
import '../../utils/input.dart';
import '../main_view.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({Key key}) : super(key: key);

  @override
  LoginState createState() => LoginState();
}

class LoginState extends State<ResetPassword> {
  @override
  void initState() {
    super.initState();
  }

  final _formKey = GlobalKey<FormState>();
  bool loginProgress = false;
  TextEditingController passwordFieldController = TextEditingController();

  String password;

  @override
  void dispose() {
    passwordFieldController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xffF9F9FA),
        elevation: 0,
        iconTheme: IconThemeData(color: Theme.of(context).textTheme.bodyText1.color),
      ),
      body: Stack(
        children: [
          const Image(
            image: const AssetImage('assets/security.png'),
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
            padding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 16.0, bottom: 16.0),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Digite sua nova senha',
                        style: Theme.of(context).textTheme.headline6,
                      ),
                      const SizedBox(height: 32.0),
                      _buildPasswordField(),
                      const SizedBox(height: 40.0),
                      // _buildPasswordField(),
                      _buildLoginButton(context),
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

  GradientButton _buildLoginButton(BuildContext context) {
    return GradientButton(
      borderRadius: BorderRadius.circular(32.0),
      child: loginProgress
          ? FittedBox(
              child: SpinKitThreeBounce(size: 30, color: Colors.white.withAlpha(100)),
            )
          : Text('Entrar', style: Theme.of(context).textTheme.bodyText2.copyWith(color: Colors.white)),
      startColor: Theme.of(context).primaryColor,
      endColor: Theme.of(context).colorScheme.secondary,
      onPressed: () async {
        await _login(context);
      },
    );
  }

  PasswordInput _buildPasswordField() {
    return PasswordInput(
      hint: 'Nova Senha',
      controller: passwordFieldController,
      onChange: (String val) {
        password = val.trim();
      },
      validator: (String val) {
        if (val.isEmpty) {
          return 'Digite a nova senha';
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
      final authService = Provider.of<AuthService>(context, listen: false);

      try {
        Response response = await authService.changePassword(password);
        if (response.statusCode == 200) {
          await Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const MainView()), (r) => false);
        }
      } catch (e) {
        _showLoginErrorDialog(context);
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
              title: const Text('Dados de login incorretos'),
              content: const Text('Verifique se o nome de usuário e senha estão corretos'),
              actions: [
                TextButton(
                  style: TextButton.styleFrom(
                    primary: Theme.of(context).primaryColor,
                  ),
                  child: const Text('OK'),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                )
              ],
            ));
  }
}
