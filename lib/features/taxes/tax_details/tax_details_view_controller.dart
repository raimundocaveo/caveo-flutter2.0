import 'package:flutter/material.dart';

import '../../../shared/components/toast.dart';
import '../../../support/components/finished.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/event_trigger.dart';
import '../../../support/utils/localize.dart';
import '../taxes_factory.dart';
import 'tax_details_view.dart';

abstract class TaxDetailsProtocol extends TaxDetailsViewModelProtocol {
  void Function()? onTapPayTax;
  void Function(String idTax)? onTapLetsbank;
  void Function()? onTapCopyBillCode;
  void Function()? onTapReissueBillTicket;
  void Function()? onStartUpdateTaxesStatus;
  void Function()? onSuccessLetsbank;
  void Function(String error)? onFailureLetsbank;
  void Function()? onSuccessUpdateTaxesStatus;
  void Function()? onStartReissueTaxBillTicket;
  void Function()? onSuccessReissueTaxBillTicket;
  void Function(String error)? onFailureGetTax;
  void Function(String error)? onFailureUpdateTaxesStatus;
  void Function(String error)? onFailureReissueTaxBillTicket;

  void didTapConfirmPayTax();
  void getTaxesById();

  void didTapConfirmReissueTaxBillTicket();
}

class TaxDetailsViewController<ViewModel extends TaxDetailsProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  static const String route = '/tax_details';

  const TaxDetailsViewController({super.key, required this.viewModel});

  @override
  State<TaxDetailsViewController> createState() => _TaxDetailsViewControllerState();
}

class _TaxDetailsViewControllerState extends State<TaxDetailsViewController> {
  final l10n = Localize.instance.l10n;
  bool _isLoading = false;

  @override
  void initState() {
    _bind();
    widget.viewModel.getTaxesById();
    EventTrigger.triggerEvent(event: Event.visualizou_detalhe_imposto);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const LoadingPlaceholder(isWithScaffold: true);
    }
    return TaxDetailsView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapLetsbank = (idTax) {
      Navigator.pushNamed(context, TaxesFactory.verificationRoute, arguments: idTax);
    };

    widget.viewModel.onTapPayTax = () {
      showDefaultBottomSheet(
        iconPath: Constants.imgPaymentPath,
        title: l10n.confirmPayments,
        message: l10n.afterMarkingAPaymentYouCannotUndo,
        onTapConfirmButton: _confirmPayTax,
        onTapCancelButton: _cancelPayTax,
      );
    };

    widget.viewModel.onFailureGetTax = (error) {
      final l10n = Localize.instance.l10n;

      if (mounted) setState(() => _isLoading = false);

      showDefaultDialog(
        content: error,
        headTitle: l10n.tryAgainLater,
      );
    };

    widget.viewModel.onTapCopyBillCode = () {
      ScaffoldMessenger.of(context).showSnackBar(
        ToastAlerts.successMessage(message: l10n.copiedBarcode),
      );
    };

    widget.viewModel.onTapReissueBillTicket = () {
      showDefaultBottomSheet(
        iconPath: Constants.imgLatePaymentPath,
        title: l10n.issueNewTicket,
        message: l10n.youWillReceiveTheNewTicket,
        onTapConfirmButton: _confirmReissueBillTicket,
        onTapCancelButton: _cancelReissueBillTicker,
      );
    };

    widget.viewModel.onStartUpdateTaxesStatus = () {
      if (mounted) setState(() => _isLoading = true);
    };

    widget.viewModel.onSuccessUpdateTaxesStatus = () {
      if (mounted) setState(() => _isLoading = false);
      Navigator.pop<bool>(context, true);
    };

    widget.viewModel.onFailureUpdateTaxesStatus = (error) {
      if (mounted) setState(() => _isLoading = false);

      showDefaultDialog(
        content: error,
        headTitle: l10n.tryAgainLater,
      );
    };

    widget.viewModel.onStartReissueTaxBillTicket = () {
      if (mounted) setState(() => _isLoading = true);
    };

    widget.viewModel.onSuccessReissueTaxBillTicket = () {
      setState(() => _isLoading = false);
      Navigator.pop<bool>(context, true);
    };

    widget.viewModel.onFailureReissueTaxBillTicket = (error) {
      if (mounted) setState(() => _isLoading = false);

      showDefaultDialog(
        content: error,
        headTitle: l10n.tryAgainLater,
      );
    };

    widget.viewModel.onSuccessLetsbank = () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => Finished(
              title: l10n.confirmPayments,
              iconPath: Constants.imgPaymentPath,
              message: 'Muito bem! Seu pagamento foi confirmado em nossa plataforma.',
              labelButton: 'Ok ;)',
              onTapButton: () {
                final predicate = ModalRoute.withName(MonthTaxesViewController.route);

                Navigator.of(context).popUntil(predicate);
              },
            ),
          ),
        );
      }
    };

    widget.viewModel.onFailureLetsbank = (error) {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => Finished(
              title: 'Erro no pagamento',
              iconPath: Constants.icRedClosePath,
              message: error,
              labelButton: 'Tentar novamente',
              onTapButton: () {
                final predicate = ModalRoute.withName(MonthTaxesViewController.route);

                Navigator.of(context).popUntil(predicate);
              },
            ),
          ),
        );
      }
    };
  }

  void _cancelPayTax() {
    Navigator.pop(context);
  }

  void _confirmPayTax() {
    Navigator.pop(context);
    widget.viewModel.didTapConfirmPayTax();
  }

  void _cancelReissueBillTicker() {
    Navigator.pop(context);
  }

  void _confirmReissueBillTicket() {
    Navigator.pop(context);
    widget.viewModel.didTapConfirmReissueTaxBillTicket();
  }
}
