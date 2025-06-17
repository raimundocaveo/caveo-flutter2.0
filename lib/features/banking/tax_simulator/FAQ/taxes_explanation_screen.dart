import 'package:flutter/material.dart';
import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/alert/alert.dart';
import '../../../../support/components/default_new_scaffold.dart';
import 'components/contact_button.dart';

class TaxesExplanationScreen extends StatelessWidget {
  const TaxesExplanationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const DefaultNewScaffold(
      title: 'Dúvidas frequentes',
      body: TaxesExplanationScreenBody(),
    );
  }
}

class TaxesExplanationScreenBody extends StatelessWidget {
  const TaxesExplanationScreenBody({super.key});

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
              Text(
                  'Como funcionam os impostos que devo pagar usando a minha empresa?',
                  style: Tokens.typography.heading01Bold.copyWith(
                    color: Tokens.colors.neutralDark.s700,
                  )),
              SizedBox(height: Tokens.spacing.s16),
              const QuickAnswer(),
              SizedBox(height: Tokens.spacing.s32),
              Text(
                'Como você tem uma empresa, é preciso pagar impostos federais, estaduais e municipais. Eles garantem que sua PJ está legalizada e podendo atuar sem problemas',
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.neutralDark.s500,
                ),
              ),
              SizedBox(height: Tokens.spacing.s24),
              Text(
                'O que são os impostos?',
                style: Tokens.typography.heading02Medium.copyWith(
                  color: Tokens.colors.neutralDark.s700,
                ),
              ),
              Text(
                'Se você tem uma empresa enquadrada no Simples Nacional, os tributos são reunidos em um único pagamento chamado DAS (Documento de Arrecadação do Simples Nacional). Ele inclui impostos federais, estaduais e municipais, como IRPJ, PIS, COFINS, ICMS e ISS.',
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.neutralDark.s500,
                ),
              ),
              SizedBox(height: Tokens.spacing.s8),
              Text(
                'Já o pró-labore é a remuneração dos sócios que atuam na administração da empresa. Sobre ele incidem dois tributos principais:',
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.neutralDark.s500,
                ),
              ),
              SizedBox(height: Tokens.spacing.s8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 16,
                    child: Transform.translate(
                      offset: Offset(2, -4),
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
                      'INSS (11%), para garantir direitos como aposentadoria e licença;',
                      style: Tokens.typography.paragraph01Regular.copyWith(
                        color: Tokens.colors.neutralDark.s500,
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 16,
                    child: Transform.translate(
                      offset: Offset(2, -4),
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
                      'IRRF, conforme a faixa de rendimento.',
                      style: Tokens.typography.paragraph01Regular.copyWith(
                        color: Tokens.colors.neutralDark.s500,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: Tokens.spacing.s24),
              Text(
                'Por que isso importa?',
                style: Tokens.typography.heading02Medium.copyWith(
                  color: Tokens.colors.neutralDark.s700,
                ),
              ),
              Text(
                  'Esses pagamentos mantêm sua empresa regularizada com o Fisco e podem impactar diretamente na carga tributária total — especialmente se o faturamento estiver alto ou se o enquadramento no anexo for feito de forma incorreta.',
                  style: Tokens.typography.paragraph01Regular.copyWith(
                    color: Tokens.colors.neutralDark.s500,
                  )),
              SizedBox(height: Tokens.spacing.s24),
              Text(
                'Facilidade aqui no App',
                style: Tokens.typography.heading02Medium.copyWith(
                  color: Tokens.colors.neutralDark.s700,
                ),
              ),
              SizedBox(height: Tokens.spacing.s12),
              Text(
                  'Você realiza o pagamento das guias disponíveis no app da Caveo. E não se preocupe, disponibilizamos tudo certinho para que não haja problema em nenhum momento.',
                  style: Tokens.typography.paragraph01Regular.copyWith(
                    color: Tokens.colors.neutralDark.s500,
                  )),
              SizedBox(height: Tokens.spacing.s8),
              Text(
                  'As guias ficam disponíveis no app entre os dias 13 e 17 de cada mês, com vencimento no dia 20.',
                  style: Tokens.typography.paragraph01Regular.copyWith(
                    color: Tokens.colors.neutralDark.s500,
                  )),
              SizedBox(height: Tokens.spacing.s24),
              Text(
                'Na prática:',
                style: Tokens.typography.heading02Medium.copyWith(
                  color: Tokens.colors.neutralDark.s700,
                ),
              ),
              SizedBox(height: Tokens.spacing.s12),
              Text(
                  'Para empresas da área médica, o enquadramento inicial é no anexo V (alíquota de 15,5%). Porém, com o pagamento de pró-labore com base em 28% do faturamento, é possível se enquadrar no anexo III (com alíquota a partir de 6%). Esse ajuste é feito automaticamente com base no Fator R.',
                  style: Tokens.typography.paragraph01Regular.copyWith(
                    color: Tokens.colors.neutralDark.s500,
                  )),
              SizedBox(height: Tokens.spacing.s8),
              Text(
                  'DAS: A partir de 6% sobre o faturamento. INSS: a alíquota deste imposto será sempre 11%, porém, haverá o IRRF conforme o quanto você faturar.',
                  style: Tokens.typography.paragraph01Regular.copyWith(
                    color: Tokens.colors.neutralDark.s500,
                  )),
              SizedBox(height: Tokens.spacing.s32),
              const ContactButton(),
              SizedBox(height: Tokens.spacing.s24),
            ],
          )),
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
          ExpansionTile(
            initiallyExpanded: true,
            tilePadding: EdgeInsets.zero,
            iconColor: Tokens.colors.brandGreen.s600,
            collapsedIconColor: Tokens.colors.success.s500,
            title: Column(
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
                  'No Simples Nacional, seu regime tributário, você paga DAS e INSS.',
                  style: Tokens.typography.paragraph02Regular.copyWith(
                    color: Tokens.colors.neutralDark.s500,
                  ),
                ),
              ],
            ),
            childrenPadding: EdgeInsets.only(top: Tokens.spacing.s12),
            children: [
              _buildItem(
                index: '1',
                title: 'DAS (Documento de Arrecadação do Simples Nacional)',
                description:
                    'Seus tributos vêm reunidos em uma única guia, chamadas DAS, que inclui impostos federais, estaduais e municipais. Pague em dia para não correr riscos de aumentar o valor ou de comprometer a regularidade da sua empresa.',
              ),
              SizedBox(height: Tokens.spacing.s12),
              _buildItem(
                index: '2',
                title: 'INSS (Instituto Nacional do Seguro Social)',
                description:
                    'Ao incluir o pró-labore (como se fosse a sua remuneração como sócio da empresa), você também paga o INSS, que garante benefícios como a aposentadoria. Sem essa contribuição, o DAS aumenta e você paga mais sem receber nenhum benefício.',
              ),
              SizedBox(height: Tokens.spacing.s8),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildItem({
    required String index,
    required String title,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 2,
          ),
          decoration: BoxDecoration(
            border: Border.all(color: Tokens.colors.brand.s800),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            index,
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
                style: Tokens.typography.paragraph02Medium
                    .copyWith(color: Tokens.colors.neutralDark.s700
                ),
              ),
              SizedBox(height: Tokens.spacing.s4),
              Text(
                description,
                style: Tokens.typography.paragraph02Regular.copyWith(
                  color: Tokens.colors.neutralDark.s500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
