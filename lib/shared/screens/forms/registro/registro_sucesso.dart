import 'package:caveo/shared/screens/forms/empresa/empresa_form.dart';
import 'package:flutter/material.dart';

class RegistroSucesso extends StatelessWidget {
  final String nome;

  RegistroSucesso({this.nome});

  @override
  Widget build(BuildContext context) {
    String imagePath = 'assets/cadastro_sucesso.png';
    String message =
        'Agora que sabemos mais sobre você, você pode tudo por aqui! Cadastre sua empresa, seus clientes e tenha total controle sobre seus servicos e faturamento.';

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
                    Text("Bem vindo(a), ${this.nome}",
                        style: Theme.of(context).textTheme.headline6),
                    SizedBox(height: 16.0),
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
