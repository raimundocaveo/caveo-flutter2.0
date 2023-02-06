import 'package:flutter/material.dart';

import '../../../components/gradient_button.dart';
import '../empresa/empresa_form.dart';

class RegistroSucesso extends StatelessWidget {
  final String? nome;

  const RegistroSucesso({this.nome});

  @override
  Widget build(BuildContext context) {
    const imagePath = 'assets/cadastro_sucesso.png';
    const message =
        'Agora que sabemos mais sobre você, você pode tudo por aqui! Cadastre sua empresa, seus clientes e tenha total controle sobre seus serviços e faturamento.';

    return Scaffold(
      body: Column(
        children: [
          Flexible(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: AspectRatio(
                      aspectRatio: 0.8,
                      child: Image(image: AssetImage(imagePath)),
                    ),
                  ),
                  Text('Olá, $nome', style: Theme.of(context).textTheme.headline6),
                  const SizedBox(height: 16.0),
                  Text(message, textAlign: TextAlign.center, style: Theme.of(context).textTheme.subtitle2)
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 25, left: 15, right: 15),
            child: GradientButton(
              borderRadius: BorderRadius.circular(32.0),
              startColor: Theme.of(context).primaryColor,
              endColor: Theme.of(context).colorScheme.secondary,
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => CompanyForm()));
              },
              child: Text(
                'Continuar',
                style: Theme.of(context).textTheme.bodyText2!.copyWith(
                      color: Colors.white,
                      fontSize: 16.0,
                    ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
