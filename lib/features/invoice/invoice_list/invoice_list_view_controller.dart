import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../models/date_range.dart';
import '../../../models/invoice.dart';
import '../../../shared/screens/forms/fatura/faturar_form.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/event_trigger.dart';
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
  void Function()? onDigitalCertificateExpired;
}

class InvoiceListViewControlle<ViewModel extends InvoiceListProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const InvoiceListViewControlle({super.key, required this.viewModel});

  @override
  State<InvoiceListViewControlle> createState() => _InvoiceListViewControlleState();
}

class _InvoiceListViewControlleState extends State<InvoiceListViewControlle> {
  final l10n = Localize.instance.l10n;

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
          context: context,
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
          context: context, 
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
        context: context,
        title: l10n.inactiveCompanyLabel,
        iconPath: Constants.icRedClosePath,
        confirmButtonLabel: l10n.activeLabel,
        message: l10n.invoiceDoNotBillingLabel,
        onTapCancelButton: () => Navigator.pop(context),
        onTapConfirmButton: widget.viewModel.didTapActivation,
      );
    };

     widget.viewModel.onDigitalCertificateExpired = () {
      showDefaultBottomSheet(
        context: context,
        iconPath: Constants.icAttention,
        title: l10n.alertAttentionTitle,
        message: l10n.homeViewDigitalCertificateExpiredMessage,
        confirmButtonLabel: l10n.homeViewDigitalCertificateConfirm,
        buttonFontSize: 16,
        titleFontSize: 20,
        onTapConfirmButton: _onTapIssueDigitalCertificate,
        height: 425,
        actionSpacingTop: 8,
        actionSpacingBottom: 16
      );
    };
  }

  Future<void> _onTapIssueDigitalCertificate() async {
    const whatsappUrl = 'https://wa.me/${Constants.whatsappDigigitalCertificateIssuer}';

    final canLaunchWhatsapp = await canLaunchUrl(Uri.parse(whatsappUrl));

    await EventTrigger.triggerEvent(event: Event.clicouEmEmitirCertificadoDigital);

    if(!mounted) {
      return;
    }

    if (!canLaunchWhatsapp) {
      Navigator.of(context).pop();

      showDefaultBottomSheet(
        context: context,
          title: l10n.alertTryAgainLaterTitle,
          iconPath: Constants.icRedClosePath,
          message: l10n.alertTryAgainLaterTitle,
          cancelButtonLabel: l10n.closeLabel,
          onTapCancelButton: Navigator.of(context).pop,
        );

      return;
    } 

    Navigator.of(context).pop();

    await launchUrl(Uri.parse(whatsappUrl));
  }

}
