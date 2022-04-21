import 'package:caveo/shared/screens/home/main_view.dart';
import 'package:caveo/shared/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../components/gradient_button.dart';
import '../../../utils/app_text_styles.dart';

class EmpresaSucesso extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    String imagePath = 'assets/cadastro_sucesso.png';
    String message = 'Sua empresa foi cadastrada com sucesso!';
    var authService = Provider.of<AuthService>(context, listen: false);

    authService.myself(force: true);

    return Scaffold(
      body: Column(
        children: [
          Flexible(
            child: Padding(
              padding: EdgeInsets.all(32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.all(16),
                    child: AspectRatio(
                      aspectRatio: 0.8,
                      child: Image(image: AssetImage(imagePath)),
                    ),
                  ),
                  Text(message, textAlign: TextAlign.center, style:TextStyles.numberDash)
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(bottom: 25, left: 15, right: 15),
            child: GradientButton(
              borderRadius: BorderRadius.circular(32.0),
              child: Text("Continuar",
                  style: Theme.of(context).textTheme.bodyText2.copyWith(color: Colors.white, fontSize: 16.0)),
              startColor: Theme.of(context).primaryColor,
              endColor: Theme.of(context).colorScheme.secondary,
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => MainView()));
              },
            ),
          ),
        ],
      ),
    );
  }
}
