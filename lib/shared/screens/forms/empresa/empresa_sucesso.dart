import 'package:caveo/shared/screens/forms/empresa/empresa_form.dart';
import 'package:flutter/material.dart';

class EmpresaSucesso extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    String imagePath = 'assets/empresa_sucesso.png';
    String message = 'Sua empresa foi cadastradas com sucesso!';

    return Scaffold(
      body: GestureDetector(
        onTap: () {
          Navigator.push(
                context, MaterialPageRoute(builder: (context) => EmpresaForm()));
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
                    Text(message,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.subtitle2)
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
