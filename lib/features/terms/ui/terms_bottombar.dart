import 'package:flutter/material.dart';

import '../../../design-system/tokens.dart';
import '../../../design-system/ui/button.dart';
import '../terms_viewmodel.dart';

class TermsBottomBar extends StatelessWidget {
  const TermsBottomBar({super.key, required this.viewModel});

  final TermsViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Tokens.colors.brandWhite.s500,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(18),
            blurRadius: 15,
            offset: const Offset(0, -1),
          ),
        ],
      ),
      width: double.infinity,
      padding: EdgeInsets.zero,
      child: SafeArea(
        minimum: EdgeInsets.symmetric(
          horizontal: Tokens.spacing.s16,
        ).copyWith(
          top: Tokens.spacing.s16,
          bottom: Tokens.spacing.s24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedBuilder(
              animation: Listenable.merge([
                viewModel.loadCommand,
                viewModel.acceptTermsCommand,
              ]),
              builder: (context, child) {
                return ButtonWidget(
                  text: 'Aceitar e continuar',
                  isDisabled: viewModel.loadCommand.value.isRunning ||
                      viewModel.acceptTermsCommand.value.isRunning,
                  isLoading: viewModel.acceptTermsCommand.value.isRunning,
                  onPressed: () => viewModel.acceptTermsCommand.execute(
                    viewModel.terms.map((term) => term.id).toList(),
                  ),
                );
              },
            ),
            SizedBox(height: Tokens.spacing.s12),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s20),
              child: Text(
                'Ao continuar, você declara que leu e está de acordo com os termos e condições de uso atualizados acima.',
                textAlign: TextAlign.center,
                style: Tokens.typography.paragraph02Regular.copyWith(
                  color: Tokens.colors.neutralDark.s500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
