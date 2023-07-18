import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../features/home/home_factory.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../components/gradient_button.dart';
import '../../../services/auth_service.dart';

class EmpresaSucesso extends StatelessWidget {
  const EmpresaSucesso({super.key});

  @override
  Widget build(BuildContext context) {
    const imagePath = 'assets/cadastro_sucesso.png';
    const message = 'Sua empresa foi cadastrada com sucesso!';
    final authService = Provider.of<AuthService>(context, listen: false);

    authService.myself(force: true);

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
                  Text(message, textAlign: TextAlign.center, style: AppFonts.golosTextMedium(24, AppColors.darkGrey))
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
                Navigator.pushNamed(context, HomeFactory.route);
              },
              child: Text(
                'Continuar',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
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
