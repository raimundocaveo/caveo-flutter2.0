import 'package:flutter/material.dart';
import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/alert/alert.dart';
import '../../../../support/components/default_new_scaffold.dart';
import 'components/contact_button.dart';

class HowToPayScreen extends StatelessWidget {
  const HowToPayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const DefaultNewScaffold(
      title: 'Dúvidas frequentes',
      body: HowToPayScreenBody(),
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
        padding: EdgeInsets.symmetric(
            horizontal: Tokens.spacing.s20, vertical: Tokens.spacing.s24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Como pago meus impostos?',
                style: Tokens.typography.heading01Bold),
            SizedBox(height: Tokens.spacing.s32),
            const QuickAnswer(),
            SizedBox(height: Tokens.spacing.s32),
            Text(
              'Você não precisa calcular nada.',
              style: Tokens.typography.heading02Medium.copyWith(
                color: Tokens.colors.neutralDark.s700,
              ),
            ),
            SizedBox(height: Tokens.spacing.s12),
            Text(
              'A Caveo faz tudo para você, de forma simples e rápida.',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutral.s500,
              ),
            ),
            SizedBox(height: Tokens.spacing.s24),
            Text(
              'Quando os impostos ficam disponíveis?',
              style: Tokens.typography.heading02Medium.copyWith(
                color: Tokens.colors.neutralDark.s700,
              ),
            ),
            SizedBox(height: Tokens.spacing.s12),
            Text(
              'Entre os dias 13 e 17 de cada mês, os tributos do mês anterior já ficam disponíveis no app da Caveo, prontos para pagamento.',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutral.s500,
              ),
            ),
            SizedBox(height: Tokens.spacing.s24),
            Text(
              'Até quando posso pagar?',
              style: Tokens.typography.heading02Medium.copyWith(
                color: Tokens.colors.neutralDark.s700,
              ),
            ),
            Text(
              'Você tem até o dia 20 para fazer o pagamento.',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutral.s500,
              ),
            ),
            SizedBox(height: Tokens.spacing.s24),
            Text(
              'Como pagar?',
              style: Tokens.typography.heading02Medium.copyWith(
                color: Tokens.colors.neutralDark.s700,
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
              style: Tokens.typography.heading02Medium.copyWith(
                color: Tokens.colors.neutralDark.s700,
              ),
            ),
            SizedBox(height: Tokens.spacing.s12),
            Text(
              'Se você perder o prazo, não é possível pagar a guia vencida.',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutral.s500,
              ),
            ),
            SizedBox(height: Tokens.spacing.s8),
            Text(
              'Mas não se preocupe:  Acesse o tributo no app e clique em Recalcular.',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutral.s500,
              ),
            ),
            SizedBox(height: Tokens.spacing.s8),
            Text(
              'Uma nova via será gerada automaticamente, com juros e multa por atraso já atualizados.',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutral.s500,
              ),
            ),
            SizedBox(height: Tokens.spacing.s32),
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
    return Alert(
      type: AlertType.success,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Resposta Rápida',
            style: Tokens.typography.paragraph01Medium.copyWith(
              foreground: Paint()
                ..shader = LinearGradient(
                  colors: [
                    Tokens.colors.brandGreen.s500,
                    Tokens.colors.digitalBlue.s500,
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
