import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../design-system/tokens.dart';
import '../../../home/home_factory.dart';
import '../list_taxes_view.dart';
import 'loading_view.dart';

class AutomaticPaymentRulesPage extends StatelessWidget {
  final ListTaxesViewModelProtocol vm;
  const AutomaticPaymentRulesPage({super.key, required this.vm});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Tokens.colors.brand.s900,
          ),
          onPressed: () {
            context.pop();
          },
        ),
      ),
      body: const AutomaticPaymentRulesBody(),
      bottomSheet: BottomSheet(vm: vm),
    );
  }
}

class BottomSheet extends StatelessWidget {
  final ListTaxesViewModelProtocol vm;
  const BottomSheet({
    super.key,
    required this.vm,
  });

  void _navigateTo(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        Tokens.spacing.s16,
        Tokens.spacing.s16,
        Tokens.spacing.s16,
        Tokens.spacing.s40,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ElevatedButton(
              onPressed: () => _handleConfirmPressed(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Tokens.colors.brand.s700,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(48),
              ),
              child: const Text('Ativar débito automático')),
          SizedBox(height: Tokens.spacing.s16),
          ElevatedButton(
              onPressed: () => _navigateTo(
                  context,
                  ListTaxesView(
                    viewModel: vm,
                  )),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(100),
                  side: BorderSide(
                    color: Tokens.colors.brand.s700,
                  ),
                ),
              ),
              child: Text(
                'Ativar em outro momento',
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.brand.s700,
                ),
              )),
        ],
      ),
    );
  }

  Future _handleConfirmPressed(BuildContext context) async {
    await context.push(
      'listTaxes',
      extra: MaterialPageRoute(
        builder: (_) => LoadingPage(
          future: vm.toggleAutomaticPayment(true),
          onSuccess: () => {
            vm.loadData(),
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (_) => ListTaxesView(viewModel: vm),
              ),
              (route) => route.settings.name == HomeFactory.route,
            )
          },
          onError: () {
            context.pop();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Erro ao ativar débito automático')),
            );
          },
        ),
      ),
    );
  }
}

class AutomaticPaymentRulesBody extends StatelessWidget {
  const AutomaticPaymentRulesBody({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(Tokens.spacing.s16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'O que você precisa saber sobre o  débito automático',
                style: Tokens.typography.heading01Bold,
              ),
              SizedBox(height: Tokens.spacing.s16),
              Container(
                padding: EdgeInsets.all(Tokens.spacing.s16),
                decoration: BoxDecoration(
                  color: Tokens.colors.neutral.s100,
                  borderRadius: BorderRadius.circular(Tokens.borderRadius.r16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ruleRow('1', 'Avisamos caso você não tenha saldo',
                        'O pagamento é feito usando o saldo disponível na sua conta da Caveo. Se não tiver saldo o suficiente, a gente te avisa antes.'),
                    const Separator(),
                    ruleRow('2', 'Pagamento feito pela manhã',
                        'Caso algo não de certo, você será notificado a tempo de pagar manualmente.'),
                    const Separator(),
                    ruleRow('3', 'Desative quando quiser',
                        'Você pode desativar o pagamento automático ate um dia antes da data definida para o pagamento do seu tributo.'),
                  ],
                ),
              ),
              SizedBox(height: Tokens.spacing.s16),
            ],
          ),
        ),
      ),
    );
  }
}

class Separator extends StatelessWidget {
  const Separator({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
          vertical: Tokens.spacing.s16, horizontal: Tokens.spacing.s8),
      child: Container(
        height: 1,
        width: double.infinity,
        color: Tokens.colors.neutral.s200,
      ),
    );
  }
}

Row ruleRow(String number, String title, String description) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        padding: EdgeInsets.symmetric(
          horizontal: Tokens.spacing.s8,
          vertical: 2,
        ),
        decoration: BoxDecoration(
          border: Border.all(color: Tokens.colors.brand.s800),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          number,
          style: Tokens.typography.paragraph01Medium.copyWith(
            color: Tokens.colors.brand.s800,
          ),
        ),
      ),
      SizedBox(width: Tokens.spacing.s8),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Tokens.typography.paragraph01Medium.copyWith(
                fontWeight: FontWeight.w600,
              ),
              softWrap: true,
              overflow: TextOverflow.visible,
            ),
            SizedBox(height: Tokens.spacing.s4),
            Text(
              description,
              style: Tokens.typography.paragraph01Regular,
              softWrap: true,
              overflow: TextOverflow.visible,
            ),
          ],
        ),
      ),
    ],
  );
}
