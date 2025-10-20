import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../shared/components/toast.dart';
import '../../../shared/services/storage_service.dart';
import '../../../support/components/finished.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/event_trigger.dart';
import '../../../support/utils/localize.dart';
import '../taxes_factory.dart';
import 'tax_details_view.dart';

abstract class TaxDetailsProtocol extends TaxDetailsViewModelProtocol {
  void Function()? onTapPayTax;
  void Function()? onTapCopyBillCode;
  void Function()? onTapReissueBillTicket;
  void Function()? onStartUpdateTaxesStatus;
  void Function(String idTax)? onTapLetsbank;
  void Function(String error)? onFailureLetsbank;
  void Function(String message)? onSuccessLetsbank;
  void Function()? onSuccessUpdateTaxesStatus;
  void Function()? onStartReissueTaxBillTicket;
  void Function()? onSuccessReissueTaxBillTicket;
  void Function(String error)? onFailureGetTax;
  void Function(String error)? onFailureUpdateTaxesStatus;
  void Function(String error)? onFailureReissueTaxBillTicket;
  void Function(String error)? onFailureTimer;
  void Function()? onShowRecalculatedTaxesAlert;
  Future<String> Function()? onSavedTime;

  void getTaxesById();
  void didTapConfirmPayTax();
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
  bool _isLoading = false;
  final _l10n = Localize.instance.l10n;

  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.getTaxesById();
    EventTrigger.triggerEvent(event: Event.visualizouDetalheImposto);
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
        context: context,
        iconPath: Constants.imgPaymentPath,
        title: _l10n.confirmPayments,
        message: _l10n.afterMarkingAPaymentYouCannotUndo,
        onTapConfirmButton: _confirmPayTax,
        onTapCancelButton: _cancelPayTax,
      );
    };

    widget.viewModel.onFailureGetTax = (error) {
      final l10n = Localize.instance.l10n;

      if (mounted) setState(() => _isLoading = false);

      showDefaultBottomSheet(
        context: context,
        title: l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        message: error,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: Navigator.of(context).pop,
      );
    };

    widget.viewModel.onFailureTimer = (error) {
      final l10n = Localize.instance.l10n;
      showDefaultBottomSheet(
        context: context, 
        title: l10n.paymentUnavailableLabel,
        iconPath: Constants.icRedClosePath,
        message: error,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: Navigator.of(context).pop,
      );
    };

    widget.viewModel.onTapCopyBillCode = () {
      ScaffoldMessenger.of(context).showSnackBar(
        ToastAlerts.successMessage(message: _l10n.copiedBarcode),
      );
    };

    widget.viewModel.onTapReissueBillTicket = () {
      showDefaultBottomSheet(
        context: context,
        iconPath: Constants.imgLatePaymentPath,
        title: _l10n.issueNewTicket,
        message: _l10n.youWillReceiveTheNewTicket,
        onTapConfirmButton: _confirmReissueBillTicket,
        onTapCancelButton: _cancelPayTax,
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

      showDefaultBottomSheet(
        context: context,
        title: _l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        message: error,
        cancelButtonLabel: _l10n.closeLabel,
        onTapCancelButton: Navigator.of(context).pop,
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

      showDefaultBottomSheet(
        context: context,
        title: _l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        message: error,
        cancelButtonLabel: _l10n.closeLabel,
        onTapCancelButton: Navigator.of(context).pop,
      );
    };

    widget.viewModel.onSuccessLetsbank = (message) {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => Finished(
              message: message,
              labelButton: _l10n.confirmationSmileLabel,
              onTapButton: _popUntil,
              title: _l10n.confirmPayments,
              iconPath: Constants.imgPaymentPath,
            ),
          ),
        );
      }
    };

    widget.viewModel.onFailureLetsbank = (error) {
      final storage = context.read<StorageService>();
      storage.setSecureValue(key: Constants.timerLabelStorage, value: DateTime.now().toString());

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => Finished(
              message: error,
              onTapButton: _popUntil,
              title: _l10n.paymentErrorTitle,
              labelButton: _l10n.tryAgainLabel,
              iconPath: Constants.icRedClosePath,
            ),
          ),
        );
      }
    };

    widget.viewModel.onSavedTime = () async {
      final storage = context.read<StorageService>();
      final dateTime = await storage.getSecureValue(key: Constants.timerLabelStorage);

      return dateTime ?? DateTime.now().subtract(const Duration(minutes: 6)).toString();
    };

    widget.viewModel.onShowRecalculatedTaxesAlert = () {
      final l10n = Localize.instance.l10n;

      showDefaultBottomSheet(
        context: context,
        title: 'Seu Imposto Foi Recalculado!',
        iconPath: Constants.icRecalculatedTax,
        message: 'Seu imposto foi recalculado e está disponível para pagamento novamente.\n\nAtenção: Os impostos recalculados tem a data de vencimento no mesmo dia da solicitação.',
        confirmButtonLabel: l10n.okLabel,
        onTapConfirmButton: _confirmAlert,
        buttonFontSize: 16,
        titleFontSize: 20,
        actionSpacingTop: 8,
        actionSpacingBottom: 16,
        descriptionFontSize: 12,
        height: 425
      );
    };
  }

  void _popUntil() {
    if (mounted) {
      final predicate = ModalRoute.withName(MonthTaxesViewController.route);
      Navigator.of(context).popUntil(predicate);
    }
  }

  void _cancelPayTax() {
    Navigator.pop(context);
  }

  void _confirmPayTax() {
    Navigator.pop(context);
    widget.viewModel.didTapConfirmPayTax();
  }

  void _confirmReissueBillTicket() {
    Navigator.pop(context);
    widget.viewModel.didTapConfirmReissueTaxBillTicket();
  }

  void _confirmAlert() {
    Navigator.pop(context);
  }
}
