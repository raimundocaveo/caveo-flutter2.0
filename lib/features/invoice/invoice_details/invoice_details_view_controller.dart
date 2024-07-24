import 'package:flutter/material.dart';

import '../../../models/editable_form_arguments.dart';
import '../../../models/invoice.dart';
import '../../../shared/components/toast.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/event_trigger.dart';
import '../../../support/utils/localize.dart';
import '../../home/home_factory.dart';
import '../billing_date/invoice_date_view_controller.dart';
import '../invoice_factory.dart';
import 'invoice_details_view.dart';

abstract class InvoiceDetailsProtocol extends InvoiceDetailsViewModelProtocol {
  void Function()? onTapCreateInvoice;
  void Function()? onTapCancelInvoice;
  void Function(Invoice invoice)? onTapAmount;
  void Function(Invoice invoice)? onTapBillingDate;
  void Function()? onSuccessCreateInvoice;
  void Function()? onSuccessCancelInvoice;
  void Function()? showModalExpiredInvoice;
  void Function(String error)? onFailureCreateInvoice;
  void Function(String error)? onFailureCancelInvoice;
  void Function()? onFailureDownloadDocument;

  void createInvoice();
  void deleteInvoice();
  void disposeListener();
  void addScrollListener();
  void onRefresh();
}

class InvoiceDetailsViewController extends StatefulWidget {
  final InvoiceDetailsProtocol viewModel;

  const InvoiceDetailsViewController({super.key, required this.viewModel});

  @override
  State<InvoiceDetailsViewController> createState() => _InvoiceDetailsViewControllerState();
}

class _InvoiceDetailsViewControllerState extends State<InvoiceDetailsViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
    EventTrigger.triggerEvent(event: Event.visualizou_detalhe_nota_fiscal);
    widget.viewModel.addScrollListener();
  }

  @override
  void dispose() {
    widget.viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InvoiceDetailsView(viewModel: widget.viewModel);
  }

  void _bind() {
    final l10n = Localize.instance.l10n;

    widget.viewModel.onSuccessCreateInvoice = () {
      ScaffoldMessenger.of(context).showSnackBar(
        ToastAlerts.successMessage(message: l10n.alertInvoiceDetatilsSuccessBillingMessage),
      );

      Navigator.of(context).popUntil((route) {
        final routeName = route.settings.name;
        return routeName == InvoiceFactory.invoiceListRoute || routeName == HomeFactory.route;
      });
    };

    widget.viewModel.onSuccessCancelInvoice = () {
      Navigator.pop(context);
    };

    widget.viewModel.onFailureCreateInvoice = (error) {
      ScaffoldMessenger.of(context).showSnackBar(ToastAlerts.failureMessage(message: error));
    };

    widget.viewModel.onFailureCancelInvoice = (error) {
      ScaffoldMessenger.of(context).showSnackBar(ToastAlerts.failureMessage(message: error));
    };

    widget.viewModel.onTapCreateInvoice = () {
      showDefaultBottomSheet(
        iconPath: Constants.imgHandDocumentPath,
        title: l10n.invoiceDetailsConfirmBillingLabel,
        message: l10n.invoiceDetailsQuestionAboutCancellationLabel,
        confirmButtonLabel: l10n.invoiceDetailsConfirmInputTitle,
        onTapCancelButton: Navigator.of(context).pop,
        onTapConfirmButton: () {
          widget.viewModel.createInvoice();
          Navigator.pop(context);
        },
      );
    };

    widget.viewModel.onTapCancelInvoice = () {
      showDefaultBottomSheet(
        height: 300,
        title: l10n.invoiceDetailsInvoiceCancelLabel,
        message: l10n.invoiceDetailsQuestionAboutCancellationLabel,
        cancelButtonLabel: l10n.invoiceDetailsIWantInputTitle,
        confirmButtonLabel: l10n.invoiceDetailsIDontWantInputTitle,
        onTapConfirmButton: Navigator.of(context).pop,
        onTapCancelButton: () {
          widget.viewModel.deleteInvoice();
          Navigator.pop(context);
        },
      );
    };

    widget.viewModel.showModalExpiredInvoice = () {
      showDefaultBottomSheet(
        height: 224,
        title: l10n.invoiceDetailsAttentionLabel,
        message: l10n.invoiceDetailsCancellationDaysLabel,
        confirmButtonLabel: l10n.invoiceDetailsOkInputTitle,
        onTapConfirmButton: Navigator.of(context).pop,
      );
    };

    widget.viewModel.onTapAmount = (invoice) {
      final arguments = EditableFormArgument<Invoice>(value: invoice, isEditable: true);

      Navigator.pushNamed(context, InvoiceFactory.invoiceAmountRoute, arguments: arguments).then((_) {
        widget.viewModel.onRefresh();
      });
    };

    widget.viewModel.onTapBillingDate = (invoice) {
      final arguments = EditableFormArgument(value: invoice, isEditable: true);
      Navigator.pushNamed(context, InvoiceDateViewController.route, arguments: arguments).then((_) {
        widget.viewModel.onRefresh();
      });
    };

    widget.viewModel.onFailureDownloadDocument = () {
      ScaffoldMessenger.of(context).showSnackBar(
        ToastAlerts.failureMessage(message: l10n.alertInvoiceDetailsFailureDownloadDocumentMessage),
      );
    };
  }
}
