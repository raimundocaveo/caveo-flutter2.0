import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../../../../design-system/tokens.dart';
import '../../../../../../../../../design-system/ui/bottom_sheet.dart';
import '../../../../../../../../../design-system/ui/button.dart';
import '../../../../../../data/models/get_opening_cities_response.dart';
import '../../../../view_models/legal_resume_viewmodel.dart';

class NotSupportedCityBottomSheet extends StatefulWidget {
  final OpeningState state;
  final CapitalCity capitalCity;

  const NotSupportedCityBottomSheet({
    super.key,
    required this.state,
    required this.capitalCity,
  });

  @override
  State<NotSupportedCityBottomSheet> createState() =>
      _NotSupportedCityBottomSheetState();
}

class _NotSupportedCityBottomSheetState
    extends State<NotSupportedCityBottomSheet> {
  late final LegalResumeViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = Provider.of<LegalResumeViewModel>(
      context,
      listen: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BottomSheetWidget(
      child: SafeArea(
        minimum: EdgeInsets.only(
          bottom: Tokens.spacing.s24,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ainda não temos suporte de\n'
              'atendimento neste município',
              style: Tokens.typography.heading01Bold.copyWith(
                color: Tokens.colors.neutral.s900,
              ),
            ),
            SizedBox(height: Tokens.spacing.s8),
            Text.rich(
              TextSpan(
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.neutral.s600,
                ),
                children: [
                  const TextSpan(
                    text: 'Mas você pode selecionar a capital do seu estado,\n',
                  ),
                  TextSpan(
                    text: widget.state.name,
                    style: Tokens.typography.paragraph01Regular.copyWith(
                      color: Tokens.colors.brand.s700,
                    ),
                  ),
                  const TextSpan(
                    text:
                        ', e continuar com o processo de\nabertura da sua empresa.',
                  ),
                ],
              ),
            ),
            SizedBox(height: Tokens.spacing.s8),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Tokens.borderRadius.r16),
                color: Tokens.colors.neutral.s100,
              ),
              padding: EdgeInsets.all(Tokens.spacing.s12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Não se preocupe, você ainda poderá atuar e emitir\n'
                    'notas fiscais em qualquer cidade do estado.',
                    style: Tokens.typography.paragraph01Regular.copyWith(
                      color: Tokens.colors.neutral.s600,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: Tokens.spacing.s24),
            ButtonWidget(
              text: 'Selecionar capital do estado',
              onPressed: () {
                viewModel.updateEnterpriseOpeningAddress(
                  viewModel.legalPerson.enterpriseOpeningAddress.copyWith(
                    city: widget.capitalCity.name,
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
            SizedBox(height: Tokens.spacing.s24),
            Center(
              child: Column(
                children: [
                  Text(
                    'Ainda com dúvidas de qual cidade selecionar?',
                    style: Tokens.typography.paragraph01Medium.copyWith(
                      color: Tokens.colors.neutral.s600,
                    ),
                  ),
                  Text(
                    'Fale conosco e veja como podemos ajudar︎',
                    style: Tokens.typography.paragraph01Medium.copyWith(
                      color: Tokens.colors.brand.s700,
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
