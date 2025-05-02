import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../api/design-system/tokens.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/svg_viewer.dart';
import '../tax_simulator_view.dart';
import 'components/contact_button_viewmodel.dart';
import 'how_to_pay_screen.dart';
import 'taxes_billing_date_screen.dart';
import 'taxes_explanation_screen.dart';

class FaqPage extends StatelessWidget {
  const FaqPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Tokens.colors.brand.s800,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Dúvidas frequentes',
          style: Tokens.typography.heading02Bold.copyWith(
            color: Colors.black,
          ),
        ),
      ),
      body: const FaqBody(),
    );
  }
}

class FaqBody extends StatelessWidget {
  const FaqBody({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SimulatorButton(),
            SizedBox(height: Tokens.spacing.s24),
            Text('Principais dúvidas',
                style: Tokens.typography.paragraph01Medium),
            SizedBox(height: Tokens.spacing.s12),
            const QuestionList(),
          ],
        ),
      ),
    );
  }
}

class SimulatorButton extends StatelessWidget {
  const SimulatorButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: Tokens.colors.brand.s800),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          backgroundColor: Colors.transparent,
          minimumSize: Size.fromHeight(Tokens.spacing.s52),
          padding: EdgeInsets.zero,
        ),
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const TaxSimulatorPage()),
          );
        },
        child: Row(
          children: [
            SizedBox(width: Tokens.spacing.s24),
            SvgViewer(
              assetPath: Constants.calculatorIcon,
              color: Tokens.colors.brand.s800,
              width: 25,
              height: 25,
            ),
            SizedBox(width: Tokens.spacing.s12),
            Text(
              'Ir para Simulador de Tributos',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.brand.s800,
              ),
            ),
            const Spacer(),
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Tokens.colors.brand.s800,
            ),
            SizedBox(width: Tokens.spacing.s24)
          ],
        ),
      ),
    );
  }
}

class QuestionList extends StatelessWidget {
  const QuestionList({super.key});

  void _navigateTo(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ContactButtonViewModel>();

    return Column(
      children: [
        SizedBox(height: Tokens.spacing.s12),
        _QuestionItem(
          icon: Constants.percentIcon,
          title:
              'Como funcionam os impostos que devo pagar usando a minha empresa?',
          onTap: () => _navigateTo(context, const TaxesExplanationScreen()),
        ),
        SizedBox(height: Tokens.spacing.s12),
        Divider(height: 1, thickness: 1, color: Tokens.colors.neutral.s200),
        SizedBox(height: Tokens.spacing.s8),
        _QuestionItem(
          icon: Constants.paymentsBudgetIcon,
          title: 'Por que o imposto no 1º mês é mais alto?',
          onTap: () => _navigateTo(context, const TaxesBillingDateScreen()),
        ),
        SizedBox(height: Tokens.spacing.s8),
        Divider(height: 1, thickness: 1, color: Tokens.colors.neutral.s200),
        SizedBox(height: Tokens.spacing.s8),
        _QuestionItem(
          icon: Constants.indefiniteIcon,
          title: 'Como eu pago meus impostos?',
          onTap: () => _navigateTo(context, const HowToPayScreen()),
        ),
        SizedBox(height: Tokens.spacing.s8),
        Divider(height: 1, thickness: 1, color: Tokens.colors.neutral.s200),
        SizedBox(height: Tokens.spacing.s8),
        _QuestionItem(
          icon: Constants.refreshIcon,
          title: 'Outros',
          onTap: () => vm.helpCommand.execute(),
        ),
      ],
    );
  }
}

class _QuestionItem extends StatelessWidget {
  final String icon;
  final String title;
  final VoidCallback onTap;

  const _QuestionItem({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s8),
      leading: SvgViewer(
        assetPath: icon,
        color: Tokens.colors.brand.s800,
        width: 25,
        height: 25,
      ),
      title: Text(title, style: Tokens.typography.paragraph01Regular),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: Tokens.colors.neutral.s400,
      ),
      onTap: onTap,
    );
  }
}
