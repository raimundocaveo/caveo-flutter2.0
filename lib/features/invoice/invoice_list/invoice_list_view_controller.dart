import 'package:flutter/material.dart';

import '../../../shared/models/fatura_model.dart';
import '../../../shared/screens/forms/fatura/fatura_review.dart';
import '../../../shared/screens/forms/fatura/faturar_form.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../invoice_factory.dart';
import '../models/monthly_invoice_range.dart';
import 'invoice_list_view.dart';

abstract class InvoiceListProtocol extends InvoiceListViewModelProtocol {
  void Function()? showActivationModal;
  void Function()? onTapRegisterInvoice;
  void Function()? onTapPreviousStep;
  void Function(Fatura invoice)? onTapRecentInvoice;
  void Function(String error)? onFailure;
  void Function(String error)? onFailureGetMonthlyInvoices;
  void Function(MonthlyInvoiceRange monthRange)? onTapInvoiceItem;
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
        showDefaultDialog(
          content: error,
          headTitle: l10n.alertTryAgainLaterTitle,
        );
      }
    };

    widget.viewModel.onFailure = (error) {
      if (mounted) {
        showDefaultDialog(
          content: error,
          headTitle: l10n.alertTryAgainLaterTitle,
        );
      }
    };

    widget.viewModel.onTapRegisterInvoice = () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const FaturarForm()),
      );
    };

    widget.viewModel.onTapPreviousStep = () {
      Navigator.pop(context);
    };

    widget.viewModel.onTapInvoiceItem = (monthRange) {
      Navigator.push(
        context,
        MaterialPageRoute(
          // TODO: remover depois
          // se quiser ver como tava o legado, é só trocar o builder
          // builder: (_) => FaturaList(filterParams: monthRange),
          builder: (_) => InvoiceFactory.monthlyInvoices(monthRange: monthRange),
        ),
      );
    };

    widget.viewModel.onTapRecentInvoice = (Fatura invoice) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => FaturaReview(
            fatura: invoice,
            enableSubmit: false,
          ),
        ),
      );
    };

    widget.viewModel.onTapRecentInvoice = (Fatura invoice) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => FaturaReview(
            fatura: invoice,
            enableSubmit: false,
          ),
        ),
      );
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
