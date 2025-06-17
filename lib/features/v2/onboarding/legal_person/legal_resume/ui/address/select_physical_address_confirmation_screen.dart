import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../../../../design-system/tokens.dart';
import '../../../../../../../../design-system/ui/button.dart';
import '../../../../../../../../design-system/ui/checkbox/checkbox.dart';
import '../../../../../../../../support/components/gradient_text.dart';
import '../../../../../../../design-system/ui/alert/alert.dart';
import '../../../domain/models/legal_person.dart';
import '../../view_models/legal_resume_viewmodel.dart';
import '../widgets/legal_resume_edit_scaffold_widget.dart';

class SelectPhysicalAddressConfirmationScreen extends StatefulWidget {
  const SelectPhysicalAddressConfirmationScreen({super.key});

  @override
  State<SelectPhysicalAddressConfirmationScreen> createState() =>
      _SelectPhysicalAddressConfirmationScreenState();
}

class _SelectPhysicalAddressConfirmationScreenState
    extends State<SelectPhysicalAddressConfirmationScreen> {
  bool _isTermsAccepted = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<LegalResumeViewModel>(context);

    return LegalResumeEditScaffoldWidget(
      title: 'Riscos e implicações ao utilizar outro tipo de endereço:',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: Tokens.colors.lightBackground.s500,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    'Se o endereço for residencial',
                    style: Tokens.typography.paragraph01Medium.copyWith(
                      color: Tokens.colors.neutral.s900,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _buildRiskItem(
                  'Seu endereço pode ser reclassificado para comercial, gerando aumento no valor do IPTU.',
                ),
                const SizedBox(height: 16),
                _buildRiskItem(
                  'Exposição pública do seu endereço no site do Governo Federal, comprometendo sua privacidade e segurança.',
                ),
                const SizedBox(height: 16),
                _buildRiskItem(
                  'Algumas prefeituras não autorizam o registro de empresas em endereços residenciais, o que pode impedir o processo de abertura e atrasar a formalização como pessoa jurídica (PJ).',
                ),
                const SizedBox(height: 16),
                _buildRiskItem(
                  'Necessário envio de IPTU e contrato de locação, caso o imóvel seja alugado, para garantir a regularidade do imóvel.',
                ),
                Divider(
                  color: Tokens.colors.neutral.s200,
                  thickness: 1,
                  height: 32,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    'Se o endereço for comercial',
                    style: Tokens.typography.paragraph01Medium.copyWith(
                      color: Tokens.colors.neutral.s900,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _buildRiskItem(
                  'Necessário envio de IPTU e contrato de locação, caso o imóvel seja alugado, para garantir a regularidade do imóvel, e também:',
                ),
                const SizedBox(height: 16),
                _buildRiskItem(
                  'Envio de Alvará de funcionamento com confirmação de funcionamento no endereço.',
                ),
                const SizedBox(height: 16),
                _buildRiskItem(
                  'Envio de Auto de Vistoria do Corpo de Bombeiros para garantir que o local segue as normas de segurança.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          CheckboxWidget(
            text:
                'Declaro que li e estou ciente dos riscos e implicações ao optar por prosseguir com meu endereço próprio.',
            isChecked: _isTermsAccepted,
            onChanged: (value) {
              setState(() {
                _isTermsAccepted = value ?? false;
              });
            },
          ),
          const SizedBox(height: 16),
          ButtonWidget(
            text: 'Continuar com o endereço próprio',
            onPressed: () {
              Navigator.pushNamed(
                context,
                '/onboarding/legal_person/legal_resume/edit_enterprise_address/verification',
              );
            },
            isDisabled: !_isTermsAccepted,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Divider(
                  color: Tokens.colors.neutral.s200,
                  thickness: 1,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'OU CONTINUE COM',
                style: Tokens.typography.paragraph02Medium.copyWith(
                  color: Tokens.colors.neutral.s500,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Divider(
                  color: Tokens.colors.neutral.s200,
                  thickness: 1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {
                viewModel.updateEnterpriseAddressType(
                  EnterpriseAddressType.virtualCaveo,
                );

                Navigator.popUntil(
                  context,
                  ModalRoute.withName('/onboarding/legal_person/legal_resume'),
                );
              },
              child: Alert(
                padding: const EdgeInsets.all(16),
                type: AlertType.success,
                body: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Endereço Virtual Caveo',
                      style: Tokens.typography.paragraph01Medium.copyWith(
                        color: Tokens.colors.neutral.s900,
                      ),
                    ),
                    const SizedBox(height: 9),
                    Row(
                      children: [
                        GradientText(
                          'Grátis por 1 ano',
                          style: Tokens.typography.heading02Medium.copyWith(
                            color: Tokens.colors.neutral.s900,
                          ),
                          gradient: LinearGradient(
                            colors: [
                              Tokens.colors.brandGreen.s500,
                              Tokens.colors.digitalBlue.s500
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'depois R\$73,00/mês',
                          style: Tokens.typography.paragraph02Regular.copyWith(
                            color: Tokens.colors.neutral.s500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildBenefitItem('Não tenha seu endereço pessoal exposto'),
                    _buildBenefitItem('Garantia de aprovação pela prefeitura'),
                    _buildBenefitItem('Não é necessário envio de documentos'),
                    _buildBenefitItem(
                        'Ativação imediata e sem dores de cabeça'),
                    const SizedBox(height: 16),
                    Text(
                      'Quero continuar com Endereço Virtual',
                      style: Tokens.typography.paragraph01Medium.copyWith(
                        color: Tokens.colors.brandGreen.s600,
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              )),
          const SizedBox(height: 112)
        ],
      ),
    );
  }

  Widget _buildRiskItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          SizedBox(
            width: 20,
            height: 20,
            child: Icon(
              Icons.arrow_forward,
              color: Tokens.colors.neutral.s500,
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Text(
              text,
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutral.s900,
              ),
              textAlign: TextAlign.start,
              softWrap: true,
            ),
          )
        ],
      ),
    );
  }

  Widget _buildBenefitItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(
            Icons.check,
            color: Tokens.colors.neutralDark.s500,
            size: 24,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: Tokens.typography.paragraph02Regular.copyWith(
                color: Tokens.colors.neutral.s900,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
