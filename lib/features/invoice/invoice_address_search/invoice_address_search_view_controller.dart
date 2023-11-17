import 'package:flutter/material.dart';

import '../../../models/invoice.dart';
import '../../../support/components/custom_error_snack_bar.dart';
import '../../../support/extensions/snack_bar_extension.dart';
import '../../../support/utils/localize.dart';
import '../invoice_factory.dart';
import 'invoice_address_search_view.dart';

abstract class InvoiceAddressSearchProtocol extends InvoiceAddressSearchViewModelProtocol {
  void Function(Invoice invoice)? onTapNextStep;
  void Function()? onFailureGetStates;
  void Function()? onFailureGetCities;

  void loadContent();
}

class InvoiceAddressSearchViewController extends StatefulWidget {
  final InvoiceAddressSearchProtocol viewModel;

  const InvoiceAddressSearchViewController({super.key, required this.viewModel});

  @override
  State<InvoiceAddressSearchViewController> createState() => _InvoiceAddressSearchViewControllerState();
}

class _InvoiceAddressSearchViewControllerState extends State<InvoiceAddressSearchViewController> {
  final l10n = Localize.instance.l10n;

  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.loadContent();
  }

  @override
  Widget build(BuildContext context) {
    return InvoiceAddressSearchView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapNextStep = (invoice) {
      Navigator.pushNamed(context, InvoiceFactory.serviceListingRoute, arguments: invoice);
    };

    widget.viewModel.onFailureGetCities = () {
      showSnackBar(CustomErrorSnackBar(text: l10n.invoiceAddressFailedCitiesLabel));
      Navigator.pop(context);
    };

    widget.viewModel.onFailureGetStates = () {
      showSnackBar(CustomErrorSnackBar(text: l10n.invoiceAddressFailedStatesLabel));
      Navigator.pop(context);
    };
  }
}
