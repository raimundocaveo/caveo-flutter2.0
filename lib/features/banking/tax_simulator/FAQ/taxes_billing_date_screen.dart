import 'package:flutter/material.dart';
import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/alert/alert.dart';
import '../../../../support/components/default_new_scaffold.dart';
import 'components/contact_button.dart';

class TaxesBillingDateScreen extends StatelessWidget {
  const TaxesBillingDateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const DefaultNewScaffold(
      title: 'Dúvidas frequentes',
      body: TaxesBillingDateScreenBody(),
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
        padding: EdgeInsets.symmetric(
            horizontal: Tokens.spacing.s20, vertical: Tokens.spacing.s24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Por que o imposto no 1º mês tem um valor mais alto?',
                style: Tokens.typography.heading01Bold),
            SizedBox(height: Tokens.spacing.s32),
            const QuickAnswer(),
            SizedBox(height: Tokens.spacing.s32),
            Text(
              'Situação comum',
              style: Tokens.typography.heading02Medium.copyWith(
                color: Tokens.colors.neutralDark.s700,
              ),
            ),
            SizedBox(height: Tokens.spacing.s12),
            Text(
              'Faturei R\$3.000 no meu primeiro mês como PJ e o imposto deu quase R\$600. No mês seguinte, caiu pela metade. O que aconteceu?',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutralDark.s500,
              ),
            ),
            SizedBox(height: Tokens.spacing.s24),
            Text(
              'Quando o médico começa a faturar, o sistema da Receita Federal:',
              style: Tokens.typography.heading02Medium.copyWith(
                color: Tokens.colors.neutralDark.s700,
              ),
            ),
            SizedBox(height: Tokens.spacing.s12),
            const BulletText('Ainda não sabe se ele paga pró-labore.'),
            const BulletText(
                'Por padrão, joga o médico no Anexo V, que tem alíquotas mais altas (15,5%).'),
            Text(
              'Anexo V: usado quando não há pró-labore suficiente.',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutralDark.s700,
              ),
            ),
            SizedBox(height: Tokens.spacing.s24),
            Text(
              'Por que isso importa?',
              style: Tokens.typography.heading02Medium.copyWith(
                color: Tokens.colors.neutralDark.s700,
              ),
            ),
            SizedBox(height: Tokens.spacing.s12),
            const BulletText('Faturamento: R\$3.000'),
            const BulletText('Anexo aplicado: V'),
            const BulletText('Alíquota: 15,5%'),
            const BulletText('DAS: R\$465,00'),
            const BulletText(
                'Pró-labore: R\$1.518 (mínimo obrigatório – precisa ser igual ou superior a 28% do faturamento)'),
            const BulletText('INSS: R\$167,00 (11% sobre o pró-labore)'),
            SizedBox(height: Tokens.spacing.s12),
            Text(
              'Total de tributos: DAS + INSS = R\$632,00',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutralDark.s500,
              ),
            ),
            SizedBox(height: Tokens.spacing.s12),
            Text(
              'Isso representa 21% do faturamento',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutralDark.s500,
              ),
            ),
            SizedBox(height: Tokens.spacing.s24),
            Text(
              'A partir do 2º mês normaliza:',
              style: Tokens.typography.heading02Medium.copyWith(
                color: Tokens.colors.neutralDark.s700,
              ),
            ),
            SizedBox(height: Tokens.spacing.s12),
            Text(
              'Se você manteve o pró-labore em ao menos 28% (mínimo R\$ 1.518), o sistema entende que você pode migrar para o Anexo III e ter alíquotas menores.',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutralDark.s500,
              ),
            ),
            SizedBox(height: Tokens.spacing.s24),
            Text(
              'Simulação real – 2º mês em diante:',
              style: Tokens.typography.heading02Medium.copyWith(
                color: Tokens.colors.neutralDark.s700,
              ),
            ),
            SizedBox(height: Tokens.spacing.s12),
            const BulletText('Faturamento: R\$3.000'),
            const BulletText('Anexo aplicado: III'),
            const BulletText('Alíquota: 6%'),
            const BulletText('DAS: R\$180,00 '),
            const BulletText('Pró-labore: R\$1.518'),
            const BulletText('INSS: R\$167,00'),
            SizedBox(height: Tokens.spacing.s12),
            Text(
              'Total de tributos: DAS + INSS = R\$347,00',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutralDark.s500,
              ),
            ),
            SizedBox(height: Tokens.spacing.s12),
            Text(
              'Isso representa 11,5% do faturamento',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutralDark.s500,
              ),
            ),
            SizedBox(height: Tokens.spacing.s24),
            Text(
              'Em resumo',
              style: Tokens.typography.heading02Medium.copyWith(
                color: Tokens.colors.neutralDark.s700,
              ),
            ),
            SizedBox(height: Tokens.spacing.s12),
            const SummaryTable(),
            SizedBox(height: Tokens.spacing.s24),
            Text(
              'Tranquilidade para médicos:',
              style: Tokens.typography.heading02Medium.copyWith(
                color: Tokens.colors.neutralDark.s700,
              ),
            ),
            Text(
              'No primeiro mês, o imposto é mais alto porque a Recita Federal ainda não reconhece o seu pró-labore. Quando você paga o valor correto (mínimo de 28%), o sistema te recompensa com uma alíquota menor, ou seja, imposto mais baixo',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutralDark.s500,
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
            'Para você economizar e pagar menos impostos, sua empresa paga um valor de pró-labore. Com ele, o imposto sobre o faturamento será de 6%, e não de 15,5% como é quando não há registro de pró-labore. Ou seja, há uma economia para sua empresa e um imposto bem menor para você pagar.',
            style: Tokens.typography.paragraph02Regular.copyWith(
              color: Tokens.colors.neutralDark.s500,
            ),
          ),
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
          color: Tokens.colors.brandGreen.s600,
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

class BulletText extends StatelessWidget {
  final String text;

  const BulletText(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 16,
          child: Transform.translate(
            offset: const Offset(2, -4),
            child: Text(
              '•',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutralDark.s500,
                fontSize: 20,
              ),
            ),
          ),
        ),
        Expanded(
          child: Text(
            text,
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.neutralDark.s500,
            ),
          ),
        ),
      ],
    );
  }
}
