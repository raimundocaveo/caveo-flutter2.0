import 'package:flutter/material.dart';

import '../../../models/invoice.dart';
import '../../../support/components/custom_snack_bar.dart';
import '../../../support/extensions/snack_bar_extension.dart';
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
      showSnackBar(const CustomSnackBar(text: 'Falha ao obter cidades'));
    };

    widget.viewModel.onFailureGetStates = () {
      showSnackBar(const CustomSnackBar(text: 'Falha ao obter estados'));
    };
  }
}
