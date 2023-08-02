import 'package:flutter/material.dart';

import '../../../models/date_range.dart';
import '../../../models/invoice.dart';
import '../../../shared/screens/forms/fatura/faturar_form.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../invoice_factory.dart';
import 'invoice_list_view.dart';

abstract class InvoiceListProtocol extends InvoiceListViewModelProtocol {
  void Function()? showActivationModal;
  void Function()? onTapRegisterInvoice;
  void Function()? onTapPreviousStep;
  void Function(Invoice invoice)? onTapRecentInvoice;
  void Function(String error)? onFailure;
  void Function(String error)? onFailureGetMonthlyInvoices;
  void Function(DateRange dateRange)? onTapInvoiceItem;
}

class InvoiceListViewControlle<ViewModel extends InvoiceListProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const InvoiceListViewControlle({super.key, required this.viewModel});

  @override
  State<InvoiceListViewControlle> createState() => _InvoiceListViewControlleState();
}

class _InvoiceListViewControlleState extends State<InvoiceListViewControlle> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.getInvoices();
    widget.viewModel.getRecentInvoices();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return InvoiceListView(viewModel: widget.viewModel);
  }

  void _bind() {
    final l10n = Localize.instance.l10n;

    widget.viewModel.onFailureGetMonthlyInvoices = (error) {
      if (mounted) {
        showDefaultBottomSheet(
          height: 440,
          title: l10n.alertTryAgainLaterTitle,
          iconPath: Constants.icRedClosePath,
          message: error,
          cancelButtonLabel: l10n.closeLabel,
          onTapCancelButton: Navigator.of(context).pop,
        );
      }
    };

    widget.viewModel.onFailure = (error) {
      if (mounted) {
        showDefaultBottomSheet(
          height: 440,
          title: l10n.alertTryAgainLaterTitle,
          iconPath: Constants.icRedClosePath,
          message: error,
          cancelButtonLabel: l10n.closeLabel,
          onTapCancelButton: Navigator.of(context).pop,
        );
      }
    };

    widget.viewModel.onTapRegisterInvoice = () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const FaturarForm()),
      ).then((_) => widget.viewModel.getRecentInvoices());
    };

    widget.viewModel.onTapPreviousStep = () {
      Navigator.pop(context);
    };

    widget.viewModel.onTapInvoiceItem = (dateRange) {
      Navigator.pushNamed(
        context,
        InvoiceFactory.monthlyInvoicesRoute,
        arguments: dateRange,
      ).then((_) => widget.viewModel.getInvoices());
    };

    widget.viewModel.onTapRecentInvoice = (Invoice invoice) {
      Navigator.pushNamed(context, InvoiceFactory.invoiceDetailsRoute, arguments: invoice);
    };

    widget.viewModel.showActivationModal = () {
      showDefaultBottomSheet(
        title: l10n.inactiveCompanyLabel,
        iconPath: Constants.icRedClosePath,
        confirmButtonLabel: l10n.activeLabel,
        message: l10n.invoiceDoNotBillingLabel,
        onTapCancelButton: () => Navigator.pop(context),
        onTapConfirmButton: widget.viewModel.didTapActivation,
      );
    };
  }
}
