import 'package:flutter/material.dart';
import '../../../../api/design-system/tokens.dart';
import 'components/contact_button.dart';

class TaxesExplanationScreen extends StatelessWidget {
  const TaxesExplanationScreen({super.key});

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
      body: const TaxesExplanationScreenBody(),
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
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                  'Como funcionam os impostos que devo pagar usando a minha empresa?',
                  style: Tokens.typography.heading01Bold),
              SizedBox(height: Tokens.spacing.s16),
              const QuickAnswer(),
              SizedBox(height: Tokens.spacing.s24),
              Text(
                'Como você tem uma empresa, é preciso pagar impostos federais, estaduais e municipais. Eles garantem que sua PJ está legalizada e podendo atuar sem problemas',
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.neutral.s500,
                ),
              ),
              SizedBox(height: Tokens.spacing.s24),
              Text(
                'O que são os impostos?',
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
                            'Se você tem uma empresa enquadrada no Simples Nacional, os tributos são reunidos em um único pagamento chamado '),
                    TextSpan(
                        text:
                            'DAS (Documento de Arrercadação do Simples Nacional).',
                        style: Tokens.typography.paragraph01Bold),
                    const TextSpan(
                        text:
                            'Ele inclui impostos federais, estaduais e municipais, como '),
                    TextSpan(
                      text: 'IRPJ, PIS, COFINS, ICMS e ISS.',
                      style: Tokens.typography.paragraph01Bold,
                    ),
                    const TextSpan(text: 'Já o '),
                    TextSpan(
                      text:
                          'pró-labore é a remuneração dos sócios que atuam na administração da empresa. ',
                      style: Tokens.typography.paragraph01Bold,
                    ),
                    const TextSpan(
                        text: 'Sobre ele incidem dois tributos principais:\n'),
                    TextSpan(
                      text: '- INSS (11%), ',
                      style: Tokens.typography.paragraph01Bold,
                    ),
                    const TextSpan(
                        text:
                            'para garantir direitos como aposentadoria e licença;\n'),
                    TextSpan(
                      text: '- IRRF, ',
                      style: Tokens.typography.paragraph01Bold,
                    ),
                    const TextSpan(text: 'conforme a faixa de rendimento.'),
                  ],
                ),
              ),
              SizedBox(height: Tokens.spacing.s24),
              Text(
                'Por que isso importa?',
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
                    const TextSpan(text: 'Esses pagamentos mantêm sua '),
                    TextSpan(
                        text: 'empresa regularizada com o Fisco ',
                        style: Tokens.typography.paragraph01Bold),
                    const TextSpan(
                        text:
                            'e podem impactar diretamente na carga tributária total — especialmente se o faturamento estiver alto ou se o enquadramento no anexo for feito de forma incorreta.'),
                  ],
                ),
              ),
              SizedBox(height: Tokens.spacing.s24),
              Text(
                'Facilidade aqui no App',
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
                    const TextSpan(text: 'Você realiza o pagamento das '),
                    TextSpan(
                        text: 'guias disponíveis no app da Caveo. ',
                        style: Tokens.typography.paragraph01Bold),
                    const TextSpan(
                        text:
                            'E não se preocupe, disponibilizamos tudo certinho para que não haja problema em nenhum momento.\n\nAs guias ficam disponíveis no app entre os dias 13 e 17 de cada mês, '),
                    TextSpan(
                        text: 'com vencimento no dia 20.',
                        style: Tokens.typography.paragraph01Bold),
                  ],
                ),
              ),
              SizedBox(height: Tokens.spacing.s24),
              Text(
                'Na prática:',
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
                    const TextSpan(text: 'Para empresas da área médica, '),
                    TextSpan(
                        text:
                            'o enquadramento inicial é no anexo V (alíquota de 15,5%).',
                        style: Tokens.typography.paragraph01Bold),
                    const TextSpan(text: 'Porém, '),
                    TextSpan(
                        text:
                            ' com o pagamento de pró-labore com base em 28% do faturamento, é possível se enquadrar no anexo III (com alíquota a partir de 6%). ',
                        style: Tokens.typography.paragraph01Bold),
                    const TextSpan(
                        text:
                            'Esse ajuste é feito automaticamente com base no Fator R.\n\n'),
                    TextSpan(
                        text: 'DAS: ',
                        style: Tokens.typography.paragraph01Bold),
                    const TextSpan(text: 'A partir de '),
                    TextSpan(
                        text: '6% sobre o faturamento.\nINSS: ',
                        style: Tokens.typography.paragraph01Bold),
                    const TextSpan(text: 'a '),
                    TextSpan(
                        text: 'alíquota deste imposto será sempre 11%, ',
                        style: Tokens.typography.paragraph01Bold),
                    const TextSpan(
                        text:
                            'porém, haverá o IRRF conforme o quanto você faturar.'),
                  ],
                ),
              ),
              SizedBox(height: Tokens.spacing.s24),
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
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border.all(color: Tokens.colors.success.s500),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ExpansionTile(
            initiallyExpanded: true,
            tilePadding: EdgeInsets.zero,
            iconColor: Tokens.colors.brand.s500,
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
                          Tokens.colors.brand.s500,
                          Tokens.colors.success.s500,
                        ],
                      ).createShader(
                        const Rect.fromLTWH(0, 0, 200, 0),
                      ),
                  ),
                ),
                SizedBox(height: Tokens.spacing.s4),
                Text(
                  'No Simples Nacional, seu regime tributário, você paga DAS e INSS.',
                  style: Tokens.typography.paragraph02Regular,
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
          padding: EdgeInsets.symmetric(
            horizontal: 10,
            vertical: Tokens.spacing.s4,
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
                style: Tokens.typography.paragraph02Regular.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: Tokens.spacing.s4),
              Text(
                description,
                style: Tokens.typography.paragraph02Regular.copyWith(
                  color: Tokens.colors.neutral.s500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
