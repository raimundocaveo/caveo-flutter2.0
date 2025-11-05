import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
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
              'Envie sua CNH digital',
              style: Tokens.typography.heading01Bold.copyWith(
                color: Tokens.colors.neutral.s900,
              ),
            ),
            SizedBox(height: Tokens.spacing.s16),
            Text(
              'Para confirmarmos sua identidade, aceitamos apenas o arquivo da sua CNH digital.',
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutral.s600,
              ),
            ),
            SizedBox(height: Tokens.spacing.s24),
            ButtonWidget(
              text: 'Selecionar arquivo',
              onPressed: () {
                viewModel.selectFileCommand.execute();
                context.pop();
              },
            ),
          ],
        ),
      ),
    );
  }
}
