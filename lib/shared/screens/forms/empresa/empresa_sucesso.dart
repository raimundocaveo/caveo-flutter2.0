import 'package:caveo/shared/screens/main_view.dart';
import 'package:caveo/shared/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EmpresaSucesso extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    String imagePath = 'assets/cadastro_sucesso.png';
    String message = 'Sua empresa foi cadastradas com sucesso!';
    var authService = Provider.of<AuthService>(context, listen: false);

    authService.myself(force: true);

    return Scaffold(
      body: GestureDetector(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => MainView()));
        },
        child: Column(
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
                    Text(message, textAlign: TextAlign.center, style: Theme.of(context).textTheme.subtitle2)
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
