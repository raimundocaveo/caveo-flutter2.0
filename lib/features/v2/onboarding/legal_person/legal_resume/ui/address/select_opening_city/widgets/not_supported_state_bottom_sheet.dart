import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../../../../design-system/tokens.dart';
import '../../../../../../../../../design-system/ui/bottom_sheet.dart';
import '../../../../../../../../../design-system/ui/button.dart';
import '../../../../../../view_models/help_button_viewmodel.dart';

class NotSupportedStateBottomSheet extends StatefulWidget {
  final String state;

  const NotSupportedStateBottomSheet({
    super.key,
    required this.state,
  });

  @override
  State<NotSupportedStateBottomSheet> createState() =>
      _NotSupportedStateBottomSheetState();
}

class _NotSupportedStateBottomSheetState
    extends State<NotSupportedStateBottomSheet> {
  late final HelpButtonViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = Provider.of<HelpButtonViewModel>(context, listen: false);
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BottomSheetWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Ainda não temos suporte de\n'
            'atendimento para os municípios no\n'
            'estado de ${widget.state}',
            style: Tokens.typography.heading01Bold.copyWith(
              color: Tokens.colors.neutral.s900,
            ),
          ),
          SizedBox(height: Tokens.spacing.s8),
          Text(
            'Mas não se preocupe, entre em contato conosco e veja como podemos ajudar.',
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.neutral.s600,
            ),
          ),
          SizedBox(height: Tokens.spacing.s16),
          SafeArea(
            minimum: const EdgeInsets.only(bottom: 16),
            child: ListenableBuilder(
              listenable: viewModel.helpCommand,
              builder: (context, child) {
                return ButtonWidget(
                  isLoading: viewModel.helpCommand.value.isRunning,
                  text: 'Falar com a gente',
                  onPressed: () => viewModel.helpCommand.execute(),
                  icon: const Icon(Icons.open_in_new),
                  variant: ButtonVariant.success,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
