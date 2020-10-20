import 'package:caveo/shared/components/gradient_button.dart';
import 'package:caveo/shared/screens/main_view.dart';
import 'package:caveo/shared/services/auth_service.dart';
import 'package:caveo/shared/utils/input.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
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
  TextEditingController emailFieldController = TextEditingController();
  TextEditingController passwordFieldController = TextEditingController();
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
          Column(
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
                                ClearableInput(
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
                                ),
                                SizedBox(height: 24.0),
                                PasswordInput(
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
                                ),
                                Align(
                                  alignment: Alignment.topRight,
                                  child: FlatButton(
                                    child: Text("Esqueceu sua senha?"),
                                    onPressed: () {},
                                  ),
                                ),
                                GradientButton(
                                  borderRadius: BorderRadius.circular(32.0),
                                  child: Text("Entrar",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyText2
                                          .copyWith(color: Colors.white)),
                                  startColor: Theme.of(context).primaryColor,
                                  endColor: Theme.of(context).accentColor,
                                  onPressed: () async {
                                    if (_formKey.currentState.validate()) {
                                      _formKey.currentState.save();
                                      print("$username and $password");
                                      final authService =
                                          Provider.of<AuthService>(context,
                                              listen: false);
                                      Response response = await authService
                                          .login(username, password);

                                      if (response.statusCode == 200) {
                                        Navigator.pushAndRemoveUntil(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    MainView()),
                                            (r) => false);
                                      }

                                      print(response);
                                    }
                                  },
                                )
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
}
