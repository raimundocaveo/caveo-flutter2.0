import 'package:caveo/shared/components/gradient_button.dart';
import 'package:caveo/shared/screens/main_view.dart';
import 'package:caveo/shared/utils/input.dart';
import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  @override
  LoginState createState() => LoginState();
}

class LoginState extends State<Login> {
  @override
  void initState() {
    super.initState();
  }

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
          Padding(
            padding: const EdgeInsets.only(top: 250),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.0),
              ),
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 24.0, vertical: 16.0),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Acesse sua conta",
                                style: Theme.of(context).textTheme.headline6,
                              ),
                              SizedBox(height: 32.0),
                              ClearableInput(hint: "Email"),
                              SizedBox(height: 24.0),
                              PasswordInput(
                                hint: "Senha",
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
                                onPressed: () {
                                  Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => MainView()));
                                },
                              )
                            ],
                          ),
                        ),
                      )
                    ]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
