import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../design-system/ui/tray/tray_widget.dart';
import '../../../../../support/utils/accounting_app_routes.dart';
import '../../view_model/business_payer_viewmodel.dart';

class DeletePayerWidget extends StatefulWidget {
  final String payerName;
  final String payerId;
  final VoidCallback onDeleteSuccess;
  const DeletePayerWidget({
    super.key,
    required this.payerName,
    required this.payerId,
    required this.onDeleteSuccess,
  });

  @override
  State<DeletePayerWidget> createState() => _DeletePayerWidgetState();
}

class _DeletePayerWidgetState extends State<DeletePayerWidget> {
  late final BusinessPayerViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = context.read<BusinessPayerViewModel>();
    _viewModel.deletePayerCommand.addListener(_listenerDeletePayer);
  }

  void _listenerDeletePayer() {
    if (_viewModel.deletePayerCommand.isSuccess) {
      widget.onDeleteSuccess();
    }
  }

  @override
  void dispose() {
    _viewModel.deletePayerCommand.removeListener(_listenerDeletePayer);
    super.dispose();
  }

  void navigateToErrorScreen() {
    Navigator.of(context).pop();
    Navigator.pushNamed(
      context,
      AccountingAppRoutes.error,
    );
  }

  @override
  Widget build(BuildContext context) {
    final payerViewModel = context.watch<BusinessPayerViewModel>();
    return TrayWidget(
      children: [
        Text(
          'Tem certeza que deseja deletar esse cliente?',
          style: Tokens.typography.heading01Bold.copyWith(
            color: Tokens.colors.neutralDark.s600,
          ),
        ),
        SizedBox(
          height: Tokens.spacing.s12,
        ),
        Text(
          'Você está tentando apagar o cliente ${widget.payerName}. Confirma que deseja apagar?',
          style: Tokens.typography.paragraph01Regular.copyWith(
            color: Tokens.colors.neutralDark.s500,
          ),
        ),
        SizedBox(
          height: Tokens.spacing.s20,
        ),
        AnimatedBuilder(
          animation: payerViewModel.deletePayerCommand,
          builder: (context, snapshot) {
            return ButtonWidget(
              variant: ButtonVariant.error,
              isDisabled: payerViewModel.deletePayerCommand.isRunning,
              text: 'Deletar cliente',
              isLoading: payerViewModel.deletePayerCommand.isRunning,
              onPressed: () async {
                try {
                  await payerViewModel.deletePayerCommand.execute(
                    widget.payerId,
                  );
                  if (!mounted) return;

                  Navigator.of(context).pop();
                  Navigator.of(context).pop();
                } on Exception {
                  navigateToErrorScreen();
                }
              },
            );
          },
        ),
        SizedBox(
          height: Tokens.spacing.s12,
        ),
        ButtonWidget(
          variant: ButtonVariant.secondary,
          text: 'Voltar',
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ],
    );
  }
}
