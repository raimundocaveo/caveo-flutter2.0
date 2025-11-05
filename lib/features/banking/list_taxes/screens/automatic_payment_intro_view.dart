import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../design-system/tokens.dart';
import '../../../../support/utils/constants.dart';
import '../list_taxes_view.dart';
import 'automatic_payment_rules_view.dart';

class AutomaticPaymentIntroPage extends StatelessWidget {
  final ListTaxesViewModelProtocol vm;
  const AutomaticPaymentIntroPage({super.key, required this.vm});

  void _onNextPressed(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AutomaticPaymentRulesPage(vm: vm),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Tokens.colors.brand.s700,
      appBar: AppBar(
        backgroundColor: Tokens.colors.brand.s700,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
          onPressed: () {
            context.pop();
          },
        ),
      ),
      body: const AutomaticPaymentIntroBody(),
      floatingActionButton: ElevatedButton(
        onPressed: () => _onNextPressed(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: Tokens.colors.brand.s700,
          shape: const CircleBorder(),
          padding: EdgeInsets.all(Tokens.spacing.s16),
        ),
        child: ClipOval(
          child: Icon(
            Icons.arrow_forward,
            color: Colors.white,
            size: Tokens.spacing.s28,
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}

class AutomaticPaymentIntroBody extends StatelessWidget {
  const AutomaticPaymentIntroBody({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsets.only(top: Tokens.spacing.s4),
              child: Image.asset(
                Constants.automaticPaymentMockup,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: EdgeInsets.all(Tokens.spacing.s4),
              child: helperText(),
            ),
          ],
        ),
      ),
    );
  }
}

Container helperText() {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.fromLTRB(
      Tokens.spacing.s12,
      Tokens.spacing.s28,
      Tokens.spacing.s12,
      100,
    ),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(Tokens.borderRadius.r16),
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Tributos pagos de forma automática',
          style: Tokens.typography.heading01Bold,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: Tokens.spacing.s8),
        Text(
          'Ativando o débito automático, os seus tributos sempre serão pagos no dia do vencimento, usando o saldo disponível na sua conta Caveo.',
          style: Tokens.typography.paragraph01Regular,
          textAlign: TextAlign.center,
        ),
      ],
    ),
  );
}
