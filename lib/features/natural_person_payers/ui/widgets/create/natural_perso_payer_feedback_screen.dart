import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../design-system/ui/gradient_background/header_backgroud.dart';
import '../../../../../support/utils/accounting_app_routes.dart';
import '../../../../../design-system/ui/gradient_background/header_title.dart';

class NaturalPersonPayerCreateFeedbackScreen extends StatefulWidget {
  const NaturalPersonPayerCreateFeedbackScreen({super.key});

  @override
  State<NaturalPersonPayerCreateFeedbackScreen> createState() => _State();
}

class _State extends State<NaturalPersonPayerCreateFeedbackScreen> {
  final headerTitle = HeaderTitle(
      title: 'Cliente cadastrado com sucesso!',
      titleColor: Tokens.colors.neutralLight.s500);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeaderBackground(
              title: headerTitle,
              descriptionColor: Tokens.colors.neutralLight.s600,
              backgroundColor: Tokens.colors.darkBackground.s500,
            ),
            SizedBox(height: Tokens.spacing.s20),
            Padding(
              padding: EdgeInsets.all(Tokens.spacing.s20),
              child: Text(
                'Com seu cliente cadastrado, você já pode emitir imediatamente uma nota fiscal para ele ou fazê-lo em outro momento.',
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.neutralDark.s500,
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: Tokens.spacing.s20, vertical: Tokens.spacing.s12),
        child: Container(
          decoration: BoxDecoration(
            color: Tokens.colors.neutralLight.s500,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(Tokens.spacing.s16),
            ),
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ButtonWidget(
                  onPressed: () {
                    Navigator.of(context).popUntil(
                      (route) =>
                          route.settings.name == AccountingAppRoutes.payer,
                    );
                  },
                  text: 'Continuar com a emissão',
                )
              ],
            ),
          ), // Add your child widget here
        ),
      ),
    );
  }
}
