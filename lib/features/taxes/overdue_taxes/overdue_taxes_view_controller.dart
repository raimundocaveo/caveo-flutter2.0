import 'package:flutter/material.dart';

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

class OverdueTaxesViewController<ViewModel extends OverdueTaxesProcol> extends StatefulWidget {
  final ViewModel viewModel;

  static const String route = '/overdue_taxes';

  const OverdueTaxesViewController({super.key, required this.viewModel});

  @override
  State<OverdueTaxesViewController> createState() => _OverdueTaxesViewControllerState();
}

class _OverdueTaxesViewControllerState extends State<OverdueTaxesViewController> { 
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
      Navigator.pushNamed(context, TaxDetailsViewController.route, arguments: id).then((haveChanged) {
        widget.viewModel.getDueTaxes();
      });
    };

    widget.viewModel.onShowRecalculatedTaxesAlert = () {
      final l10n = Localize.instance.l10n;

      showDefaultBottomSheet(
        title: 'Seu Impostos Foram\nRecalculados!',
        iconPath: Constants.icRecalculatedTax,
        message: 'Seus impostos foram recalculados e estão disponíveis para pagamento novamente\n\nAtenção: Os impostos recalculados tem a data de vencimento no mesmo dia da solicitação.',
        confirmButtonLabel: l10n.okLabel,
        onTapConfirmButton: _confirmAlert,
        height: 450,
        buttonFontSize: 16,
        titleFontSize: 20,
        actionSpacingTop: 8,
        actionSpacingBottom: 16,
        descriptionFontSize: 12,
      );
    };

    widget.viewModel.onFailureRecalculateTaxes = (error) {
      final l10n = Localize.instance.l10n;

      if (mounted) setState(() => _isLoading = false);

      showDefaultBottomSheet(
        title: l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        message: error,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: Navigator.of(context).pop,
      );
    };
  }

  void _confirmAlert() {
    Navigator.pop(context);
  }
}
