import 'package:flutter/material.dart';

import '../../../shared/components/page_container.dart';
import '../../../shared/utils/alert_utils.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/event_trigger.dart';
import '../../../support/utils/localize.dart';
import 'tax_details_view.dart';

abstract class TaxDetailsProtocol extends TaxDetailsViewModelProtocol {
  void Function() onTapPayTax;
  void Function() onTapCopyBillCode;
  void Function() onTapReissueBillTicket;
  void Function() onStartUpdateTaxesStatus;
  void Function() onSuccessUpdateTaxesStatus;
  void Function() onStartReissueTaxBillTicket;
  void Function() onSuccessReissueTaxBillTicket;
  void Function(String error) onFailureUpdateTaxesStatus;
  void Function(String error) onFailureReissueTaxBillTicket;

  void didTapConfirmPayTax();
  void didTapConfirmReissueTaxBillTicket();
}

class TaxDetailsViewController<ViewModel extends TaxDetailsProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  static const String route = '/tax_details';

  const TaxDetailsViewController({Key key, @required this.viewModel}) : super(key: key);

  @override
  State<TaxDetailsViewController> createState() => _TaxDetailsViewControllerState();
}

class _TaxDetailsViewControllerState extends State<TaxDetailsViewController> {
  final l10n = Localize.instance.l10n;
  bool _isLoading = false;

  Widget get _bodyWidget {
    if (_isLoading) return const LoadingPlaceholder();
    return TaxDetailsView(viewModel: widget.viewModel);
  }

  @override
  void initState() {
    _bind();
    EventTrigger.triggerEvent(event: Event.visualizou_detalhe_imposto);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PageContainer(
      child: _bodyWidget,
      pageTitle: l10n.ticketData,
    );
  }

  void _bind() {
    widget.viewModel.onTapPayTax = () {
      showDefaultBottomSheet(
        iconPath: Constants.imgPaymentPath,
        title: l10n.confirmPayments,
        message: l10n.afterMarkingAPaymentYouCannotUndo,
        onTapConfirmButton: _confirmPayTax,
        onTapCancelButton: _cancelPayTax,
      );
    };

    widget.viewModel.onTapCopyBillCode = () {
      AlertUtils.notifySuccess(
        context: context,
        message: l10n.copiedBarcode,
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
      if (mounted) setState(() => _isLoading = false);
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
      if (mounted) setState(() => _isLoading = false);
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
