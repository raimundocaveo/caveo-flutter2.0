import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/domain/entities/logger_metadata.dart';
import '../../../shared/components/toast.dart';
import '../../../shared/services/auth_service.dart';
import '../../../shared/services/logger/logger_service.dart';
import '../../../shared/utils/launch_url.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../tax_details/tax_details_view_controller.dart';
import 'overdue_taxes_view.dart';

abstract class OverdueTaxesProcol extends OverdueTaxesViewModelProtocol {
  void getDueTaxes();
  void Function(String id)? onTapTax;
  void Function(String error)? onFailureRecalculateTaxes;
  void Function()? onShowRecalculatedTaxesAlert;
}

class OverdueTaxesViewController<ViewModel extends OverdueTaxesProcol>
    extends StatefulWidget {
  final ViewModel viewModel;

  static const String route = '/overdue_taxes';

  const OverdueTaxesViewController({super.key, required this.viewModel});

  @override
  State<OverdueTaxesViewController> createState() =>
      _OverdueTaxesViewControllerState();
}

class _OverdueTaxesViewControllerState
    extends State<OverdueTaxesViewController> {
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.getDueTaxes();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const LoadingPlaceholder(isWithScaffold: true);
    }
    return OverdueTaxesView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapTax = (id) {
      Navigator.pushNamed(
        context,
        TaxDetailsViewController.route,
        arguments: id,
      ).then((haveChanged) {
        if (mounted) {
          widget.viewModel.getDueTaxes();
        }
      });
    };

    widget.viewModel.onShowRecalculatedTaxesAlert = () {
      if (!mounted) return;

      final l10n = Localize.instance.l10n;

      showDefaultBottomSheet(
        context: context,
        title: l10n.alertTaxesRecalculatedTitle,
        iconPath: Constants.icRecalculatedTax,
        message: l10n.alertTaxesRecalculatedMessage,
        confirmButtonLabel: l10n.viewRecalculatedTaxes,
        onTapConfirmButton: _confirmAlert,
        height: 450,
        buttonFontSize: 16,
        titleFontSize: 20,
        actionSpacingTop: 8,
        actionSpacingBottom: 16,
        descriptionFontSize: 12,
      );
    };

    widget.viewModel.onFailureRecalculateTaxes = (error) async {
      if (!mounted) return;

      final l10n = Localize.instance.l10n;
      final suporte = Provider.of<AuthService>(context, listen: false);
      final whatsappUrl = await suporte.whatsAppNumber();

      if (!mounted) return;

      setState(() => _isLoading = false);

      if (!mounted) return;

      showDefaultBottomSheet(
        context: context,
        title: l10n.taxesRecalculatedErrorTitle,
        iconPath: Constants.icRedClosePath,
        message: l10n.taxesRecalculatedErrorMessage,
        confirmButtonLabel: l10n.taxesRecalculatedErrorButton,
        onTapConfirmButton: () async {
          if (!mounted) return;
          context.pop();

          try {
            await LaunchUrl.launchInBrowser(whatsappUrl);
          } on Error catch (e, stackTrace) {
            LoggerService.error(
              'Erro ao abrir link do whatsapp',
              error: e,
              metadata: LoggerMetadata(
                resource: 'OverdueTaxesViewController',
                additionalData: {'action': 'open_whatsapp_link'},
                response: {
                  'error_message': e.toString(),
                  'stack_trace': stackTrace.toString(),
                },
              ),
            );

            if (!mounted) return;

            ScaffoldMessenger.of(context).showSnackBar(
              ToastAlerts.failureMessage(
                message: 'Erro ao abrir link do whatsapp: $error',
              ),
            );
          }
        },
      );
    };
  }

  void _confirmAlert() {
    context.pop();
  }
}
