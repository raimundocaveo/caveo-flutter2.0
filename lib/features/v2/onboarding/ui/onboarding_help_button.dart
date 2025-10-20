import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../design-system/tokens.dart';
import '../view_models/help_button_viewmodel.dart';

class OnboardingHelpButton extends StatefulWidget {
  final Color? textColor;
  final Color? iconColor;
  const OnboardingHelpButton({super.key, this.textColor, this.iconColor});

  @override
  State<OnboardingHelpButton> createState() => _OnboardingHelpButtonState();
}

class _OnboardingHelpButtonState extends State<OnboardingHelpButton> {
  late HelpButtonViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = Provider.of<HelpButtonViewModel>(context, listen: false);
    viewModel.helpCommand.addListener(_listenable);
  }

  void _listenable() {
    final viewModel = context.read<HelpButtonViewModel>();

    if (viewModel.helpCommand.value.isFailure) {
      debugPrint('jkflsjdalkf');
    }
  }

  @override
  void dispose() {
    super.dispose();
    viewModel.helpCommand.removeListener(_listenable);
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<HelpButtonViewModel>();
    final textColor = widget.textColor ?? Tokens.colors.neutralDark.s500;
    final iconColor = widget.textColor ?? Tokens.colors.neutralDark.s500;

    return OutlinedButton(
      style: ButtonStyle(
        padding: WidgetStateProperty.all<EdgeInsetsGeometry>(
          const EdgeInsets.all(0),
        ),
        side: WidgetStateProperty.all(BorderSide.none),
        backgroundColor:
            const WidgetStatePropertyAll<Color>(Colors.transparent),
        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
          const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
        ),
      ),
      onPressed: () {
        viewModel.helpCommand.execute();
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Ajuda',
              style: Tokens.typography.paragraph01Medium
                  .copyWith(color: textColor)),
          const SizedBox(width: 8),
          ListenableBuilder(
              listenable: viewModel.helpCommand,
              builder: (context, snapshot) {
                if (viewModel.helpCommand.value.isRunning) {
                  return SizedBox(
                    height: 16,
                    width: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Tokens.colors.neutralDark.s500,
                    ),
                  );
                }

                return Icon(
                  Icons.help_outline,
                  color: iconColor,
                );
              }),
        ],
      ),
    );
  }
}
