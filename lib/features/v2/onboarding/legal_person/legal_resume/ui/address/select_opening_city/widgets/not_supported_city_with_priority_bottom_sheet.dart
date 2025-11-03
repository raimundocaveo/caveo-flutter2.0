import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../../../../../../../../design-system/tokens.dart';
import '../../../../../../../../../design-system/ui/bottom_sheet.dart';
import '../../../../../../../../../design-system/ui/button.dart';
import '../../../../../../../../../support/utils/constants.dart';
import '../../../../../../data/models/get_opening_cities_response.dart';
import '../../../../../../view_models/help_button_viewmodel.dart';
import '../../../../view_models/legal_resume_viewmodel.dart';

class NotSupportedCityWithPriorityBottomSheet extends StatefulWidget {
  final PriorityCity priorityCity;
  final OpeningState state;

  const NotSupportedCityWithPriorityBottomSheet({
    super.key,
    required this.priorityCity,
    required this.state,
  });

  @override
  State<NotSupportedCityWithPriorityBottomSheet> createState() =>
      _NotSupportedCityWithPriorityBottomSheetState();
}

class _NotSupportedCityWithPriorityBottomSheetState
    extends State<NotSupportedCityWithPriorityBottomSheet> {
  late final HelpButtonViewModel viewModel;
  late final LegalResumeViewModel legalResumeViewModel;

  @override
  void initState() {
    super.initState();
    viewModel = Provider.of<HelpButtonViewModel>(context, listen: false);
    legalResumeViewModel = Provider.of<LegalResumeViewModel>(
      context,
      listen: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BottomSheetWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Nossa sugestão é que sua empresa\nseja aberta em ${widget.priorityCity.name}/${widget.state.uf}.',
            style: Tokens.typography.heading01Bold.copyWith(
              color: Tokens.colors.neutral.s900,
            ),
          ),
          SizedBox(height: Tokens.spacing.s8),
          Text.rich(
            TextSpan(
              text:
                  'Não temos suporte de atendimento no município que você escolheu, ',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutral.s600,
              ),
              children: [
                TextSpan(
                  text:
                      'mas sua empresa pode ser aberta em ${widget.priorityCity.name}.\n',
                  style: Tokens.typography.paragraph01Regular.copyWith(
                    color: Tokens.colors.success.s700,
                  ),
                ),
                TextSpan(
                  text: 'As vantagens são:',
                  style: Tokens.typography.paragraph01Regular,
                ),
              ],
            ),
          ),
          SizedBox(height: Tokens.spacing.s16),
          _buildAdvantagesCard(context),
          SizedBox(height: Tokens.spacing.s24),
          ButtonWidget(
            text: 'Abrir em ${widget.priorityCity.name}',
            onPressed: () {
              legalResumeViewModel.updateEnterpriseOpeningAddress(
                legalResumeViewModel.legalPerson.enterpriseOpeningAddress
                    .copyWith(
                  city: widget.priorityCity.name,
                  state: widget.state.uf,
                ),
              );
              Navigator.of(context).popUntil(
                (route) =>
                    route.settings.name ==
                    '/onboarding/legal_person/legal_resume',
              );
            },
          ),
          SizedBox(height: Tokens.spacing.s16),
          Center(
            child: Column(
              children: [
                Text(
                  'Ainda com dúvidas de qual cidade selecionar?',
                  style: Tokens.typography.paragraph01Regular.copyWith(
                    color: Tokens.colors.neutral.s600,
                  ),
                ),
                GestureDetector(
                  onTap: () => viewModel.helpCommand.execute(),
                  child: Text(
                    'Fale conosco e veja como podemos ajudar',
                    style: Tokens.typography.paragraph01Bold.copyWith(
                      color: Tokens.colors.success.s700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildAdvantagesCard(BuildContext context) {
    final advantages = [
      'Economia nas taxas anuais para manutenção da sua empresa;',
      'Não é impeditivo para emitir notas fiscais em outras cidades;',
      'Abertura da empresa é mais rápida.',
    ];

    final icons = [
      Constants.icCurrencyExchange,
      Constants.icPayTaxes,
      Constants.icTimer,
    ];

    return Container(
      decoration: BoxDecoration(
        color: Tokens.colors.neutral.s50,
        borderRadius: BorderRadius.circular(Tokens.borderRadius.r16),
      ),
      padding: EdgeInsets.all(Tokens.spacing.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(advantages.length, (index) {
          return Padding(
            padding: EdgeInsets.only(
              bottom: index == advantages.length - 1 ? 0 : Tokens.spacing.s12,
            ),
            child: Row(
              children: [
                SvgPicture.asset(
                  icons[index],
                ),
                SizedBox(width: Tokens.spacing.s8),
                Expanded(
                  child: Text(
                    advantages[index],
                    style: Tokens.typography.paragraph01Regular.copyWith(
                      color: Tokens.colors.neutral.s700,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
