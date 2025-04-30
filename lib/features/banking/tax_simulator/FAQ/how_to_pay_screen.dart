import 'package:flutter/material.dart';
import '../../../../api/design-system/tokens.dart';
import 'components/contact_button.dart';

class HowToPayScreen extends StatelessWidget {
  const HowToPayScreen({super.key});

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
      body: const HowToPayScreenBody(),
    );
  }
}

class HowToPayScreenBody extends StatelessWidget {
  const HowToPayScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Como pago meus impostos?',
                style: Tokens.typography.heading01Bold),
            SizedBox(height: Tokens.spacing.s24),
            const QuickAnswer(),
            SizedBox(height: Tokens.spacing.s24),
            Text(
              'Você não precisa calcular nada.',
              style: Tokens.typography.heading01Bold.copyWith(
                color: Tokens.colors.neutral.s900,
              ),
            ),
            SizedBox(height: Tokens.spacing.s24),
            RichText(
              text: TextSpan(
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.neutral.s500,
                ),
                children: [
                  const TextSpan(text: 'A '),
                  TextSpan(
                      text: 'Caveo ', style: Tokens.typography.paragraph01Bold),
                  const TextSpan(text: 'faz isso por você.'),
                ],
              ),
            ),
            SizedBox(height: Tokens.spacing.s24),
            Text(
              'Quando os impostos ficam disponíveis?',
              style: Tokens.typography.paragraph01Bold.copyWith(
                color: Tokens.colors.neutral.s900,
              ),
            ),
            RichText(
              text: TextSpan(
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.neutral.s500,
                ),
                children: [
                  TextSpan(
                      text: 'Entre os dias 13 e 17 de cada mês, ',
                      style: Tokens.typography.paragraph01Bold),
                  const TextSpan(text: 'os tributos do mês anterior já ficam '),
                  TextSpan(
                      text: 'disponíveis no app da Caveo, ',
                      style: Tokens.typography.paragraph01Bold),
                  const TextSpan(text: 'prontos para pagamento.'),
                ],
              ),
            ),
            SizedBox(height: Tokens.spacing.s24),
            Text(
              'Até quando posso pagar?',
              style: Tokens.typography.paragraph01Bold.copyWith(
                color: Tokens.colors.neutral.s900,
              ),
            ),
            RichText(
              text: TextSpan(
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.neutral.s500,
                ),
                children: [
                  const TextSpan(text: 'Você tem '),
                  TextSpan(
                      text: 'até o dia 20 ',
                      style: Tokens.typography.paragraph01Bold),
                  const TextSpan(text: 'para fazer o pagamento.'),
                ],
              ),
            ),
            SizedBox(height: Tokens.spacing.s24),
            Text(
              'Como pagar?',
              style: Tokens.typography.paragraph01Bold.copyWith(
                color: Tokens.colors.neutral.s900,
              ),
            ),
            Text(
              'Com a Conta PJ Inteligente da Caveo, em um clique você paga todos os seus tributos. Ou você pode copiar o código de barras e abrir outro app da sua conta bancária PJ para pagar.',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutral.s500,
              ),
            ),
            SizedBox(height: Tokens.spacing.s24),
            Text(
              'Esqueceu de pagar?',
              style: Tokens.typography.paragraph01Bold.copyWith(
                color: Tokens.colors.neutral.s900,
              ),
            ),
            RichText(
              text: TextSpan(
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.neutral.s500,
                ),
                children: [
                  const TextSpan(
                      text:
                          'Se você perder o prazo, não é possível pagar a guia vencida. Mas não se preocupe:\n\nAcesse o tributo no app e clique em '),
                  TextSpan(
                      text: 'Recalcular.\n\n',
                      style: Tokens.typography.paragraph01Bold),
                  const TextSpan(
                      text: 'Uma nova via será gerada automaticamente, '),
                  TextSpan(
                      text: 'com juros e multa por atraso já atualizados.\n\n',
                      style: Tokens.typography.paragraph01Bold),
                ],
              ),
            ),
            const ContactButton(),
            SizedBox(height: Tokens.spacing.s24),
          ],
        ),
      ),
    );
  }
}

class QuickAnswer extends StatelessWidget {
  const QuickAnswer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border.all(color: Tokens.colors.success.s500),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Resposta Rápida',
            style: Tokens.typography.paragraph01Medium.copyWith(
              foreground: Paint()
                ..shader = LinearGradient(
                  colors: [
                    Tokens.colors.brand.s500,
                    Tokens.colors.success.s500,
                  ],
                ).createShader(
                  const Rect.fromLTWH(0, 0, 200, 0),
                ),
            ),
          ),
          SizedBox(height: Tokens.spacing.s12),
          Text(
            'O pagamento deve ser feito até o dia 20 e você pode pagar com apenas um clique usando a sua Conta PJ Inteligente da Caveo, ou copiando o código de barras e pagando por outro app.Se perder o vencimento, é só clicar em \'Recalcular\' e uma nova guia, agora com juros, será gerada automaticamente',
            style: Tokens.typography.paragraph02Regular,
          ),
          SizedBox(height: Tokens.spacing.s4)
        ],
      ),
    );
  }
}
