import 'package:flutter/material.dart';
import '../../../../api/design-system/tokens.dart';
import 'components/contact_button.dart';

class TaxesBillingDateScreen extends StatelessWidget {
  const TaxesBillingDateScreen({super.key});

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
      body: const TaxesBillingDateScreenBody(),
    );
  }
}

class TaxesBillingDateScreenBody extends StatelessWidget {
  const TaxesBillingDateScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Por que o imposto no 1º mês tem um valor mais alto?',
                style: Tokens.typography.heading01Bold),
            SizedBox(height: Tokens.spacing.s24),
            const QuickAnswer(),
            SizedBox(height: Tokens.spacing.s24),
            Text(
              'Situação comum',
              style: Tokens.typography.paragraph01Bold.copyWith(
                color: Tokens.colors.neutral.s900,
              ),
            ),
            Text(
              'Faturei R\$3.000 no meu primeiro mês como PJ e o imposto deu quase R\$600. No mês seguinte, caiu pela metade. O que aconteceu?',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutral.s500,
              ),
            ),
            SizedBox(height: Tokens.spacing.s24),
            Text(
              'Quando o médico começa a faturar, o sistema da Receita Federal:',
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
                  const TextSpan(text: '• Ainda '),
                  TextSpan(
                      text: 'não sabe se ele paga pró-labore.\n',
                      style: Tokens.typography.paragraph01Bold),
                  const TextSpan(text: '• Por padrão, joga o médico no '),
                  TextSpan(
                      text: 'Anexo V',
                      style: Tokens.typography.paragraph01Bold),
                  const TextSpan(
                      text: ', que tem alíquotas mais altas (15,5%).\n\n'),
                  TextSpan(
                      text:
                          'Anexo V: usado quando não há pró-labore suficiente.',
                      style: Tokens.typography.paragraph01Bold),
                ],
              ),
            ),
            SizedBox(height: Tokens.spacing.s24),
            Text(
              'Simulação real – 1º mês:',
              style: Tokens.typography.paragraph01Bold.copyWith(
                color: Tokens.colors.neutral.s900,
              ),
            ),
            SizedBox(height: Tokens.spacing.s4),
            RichText(
              text: TextSpan(
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.neutral.s500,
                ),
                children: [
                  const TextSpan(text: 'Faturamento: '),
                  TextSpan(
                      text: 'R\$3.000\n',
                      style: Tokens.typography.paragraph01Bold),
                  const TextSpan(text: 'Anexo aplicado: '),
                  TextSpan(
                      text: 'V\n', style: Tokens.typography.paragraph01Bold),
                  const TextSpan(text: 'Alíquota: '),
                  TextSpan(
                      text: '15,5%\n',
                      style: Tokens.typography.paragraph01Bold),
                  const TextSpan(text: 'DAS: '),
                  TextSpan(
                      text: 'R\$465,00\n',
                      style: Tokens.typography.paragraph01Bold),
                  const TextSpan(text: 'Pró-labore: '),
                  TextSpan(
                      text:
                          'R\$1.518 (mínimo obrigatório – precisa ser igual ou superior a 28% do faturamento)\n',
                      style: Tokens.typography.paragraph01Bold),
                  const TextSpan(text: 'INSS: '),
                  TextSpan(
                      text:
                          'R\$167,00 (11% sobre o pró-labore)\n\nTotal de tributos:\nDAS + INSS = R\$632,00\n\nIsso representa 21% do faturamento.',
                      style: Tokens.typography.paragraph01Bold),
                ],
              ),
            ),
            SizedBox(height: Tokens.spacing.s24),
            Text(
              'A partir do 2º mês normaliza:',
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
                          'Se você manteve o pró-labore em ao menos 28% (mínimo R\$ 1.518), o sistema entende que você pode '),
                  TextSpan(
                      text: 'migrar para o Anexo III ',
                      style: Tokens.typography.paragraph01Bold),
                  const TextSpan(text: 'e ter alíquotas menores.'),
                ],
              ),
            ),
            SizedBox(height: Tokens.spacing.s24),
            Text(
              'Simulação real – 2º mês em diante:',
              style: Tokens.typography.paragraph01Bold.copyWith(
                color: Tokens.colors.neutral.s900,
              ),
            ),
            SizedBox(height: Tokens.spacing.s4),
            RichText(
              text: TextSpan(
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.neutral.s500,
                ),
                children: [
                  const TextSpan(text: 'Faturamento: '),
                  TextSpan(
                      text: 'R\$3.000\n',
                      style: Tokens.typography.paragraph01Bold),
                  const TextSpan(text: 'Anexo aplicado: '),
                  TextSpan(
                      text: 'III\n', style: Tokens.typography.paragraph01Bold),
                  const TextSpan(text: 'Alíquota estimada: '),
                  TextSpan(
                      text: '6%\n', style: Tokens.typography.paragraph01Bold),
                  const TextSpan(text: 'DAS: '),
                  TextSpan(
                      text: 'R\$180,00\n',
                      style: Tokens.typography.paragraph01Bold),
                  const TextSpan(text: 'Pró-labore: '),
                  TextSpan(
                      text: 'R\$1.518\n',
                      style: Tokens.typography.paragraph01Bold),
                  const TextSpan(text: 'INSS: '),
                  TextSpan(
                      text:
                          'R\$167,00\n\nTotal de tributos:\nDAS + INSS = R\$347,00\n\nAgora, apenas 11,5% do faturamento.',
                      style: Tokens.typography.paragraph01Bold),
                ],
              ),
            ),
            SizedBox(height: Tokens.spacing.s24),
            Text(
              'Em resumo',
              style: Tokens.typography.paragraph01Bold.copyWith(
                color: Tokens.colors.neutral.s900,
              ),
            ),
            SizedBox(height: Tokens.spacing.s12),
            const SummaryTable(),
            SizedBox(height: Tokens.spacing.s24),
            Text(
              'Tranquilidade para médicos:',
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
                  const TextSpan(text: 'No primeiro mês, '),
                  TextSpan(
                      text:
                          'o imposto é mais alto porque a Recita Federal ainda não reconhece o seu pró-labore.\n',
                      style: Tokens.typography.paragraph01Bold),
                  const TextSpan(
                      text:
                          'Quando você paga o valor correto (mínimo de 28%), o sistema te recompensa com uma alíquota menor, ou seja, imposto mais baixo'),
                ],
              ),
            ),
            SizedBox(height: Tokens.spacing.s24),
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
            'Para você economizar e pagar menos impostos, sua empresa paga um valor de pró-labore. Com ele, o imposto sobre o faturamento será de 6%, e não de 15,5% como é quando não há registro de pró-labore. Ou seja, há uma economia para sua empresa e um imposto bem menor para você pagar.',
            style: Tokens.typography.paragraph02Regular,
          ),
          SizedBox(height: Tokens.spacing.s4)
        ],
      ),
    );
  }
}

class SummaryTable extends StatelessWidget {
  const SummaryTable({super.key});

  @override
  Widget build(BuildContext context) {
    Widget rowItem(String label, List<String> values) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: Tokens.spacing.s8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Flexible(
              flex: 30,
              fit: FlexFit.tight,
              child: Padding(
                padding: EdgeInsets.only(left: Tokens.spacing.s20),
                child: Text(
                  label,
                  style: Tokens.typography.paragraph02Regular.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            ...values.map((value) => Flexible(
                  flex: 20,
                  fit: FlexFit.tight,
                  child:
                      Text(value, style: Tokens.typography.paragraph02Regular),
                )),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        rowItem('Impostos / mês', ['1º mês', '2º mês']),
        Container(
          height: 2,
          color: Tokens.colors.success.s500,
          margin: EdgeInsets.only(bottom: Tokens.spacing.s8),
        ),
        rowItem('DAS (Anexo)', ['R\$465,00 (V)', '+R\$180,00 (III)']),
        rowItem('INSS', ['R\$167,00', 'R\$167,00']),
        rowItem('Total', ['R\$632,00', 'R\$347,00']),
        rowItem('% sobre receita', ['21%', '11,5%']),
      ],
    );
  }
}
