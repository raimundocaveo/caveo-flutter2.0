import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../../../../design-system/tokens.dart';
import '../../../../../../../../../design-system/ui/bottom_sheet.dart';
import '../../../../../../../../../design-system/ui/button.dart';
import '../view_models/personal_identification_viewmodel.dart';

class DigitalDriverLicenseBottomSheet extends StatefulWidget {
  const DigitalDriverLicenseBottomSheet({
    super.key,
  });

  @override
  State<DigitalDriverLicenseBottomSheet> createState() =>
      _DigitalDriverLicenseBottomSheetState();
}

class _DigitalDriverLicenseBottomSheetState
    extends State<DigitalDriverLicenseBottomSheet> {
  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PersonalIdentificationViewModel>();
    return BottomSheetWidget(
      child: SafeArea(
        minimum: EdgeInsets.only(
          bottom: Tokens.spacing.s24,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Envie sua CNH conforme exigido pelo governo',
              style: Tokens.typography.heading01Bold.copyWith(
                color: Tokens.colors.neutral.s900,
              ),
            ),
            SizedBox(height: Tokens.spacing.s8),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Para validar sua identidade, ',
                    style: Tokens.typography.paragraph01Regular.copyWith(
                      color: Tokens.colors.neutral.s500,
                    ),
                  ),
                  TextSpan(
                    text: 'aceitamos apenas a CNH no modelo digital oficial ',
                    style: Tokens.typography.paragraph01Regular.copyWith(
                      color: Tokens.colors.brand.s700,
                    ),
                  ),
                  TextSpan(
                    text:
                        'disponível no app Carteira Digital de Trânsito (gov.br).',
                    style: Tokens.typography.paragraph01Regular.copyWith(
                      color: Tokens.colors.neutral.s500,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: Tokens.spacing.s24),
            ButtonWidget(
              text: 'Selecionar arquivo',
              onPressed: () {
                viewModel.selectFileCommand.execute();
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      ),
    );
  }
}
