import 'package:flutter/material.dart';

import '../../../models/editable_form_arguments.dart';
import '../../../models/invoice.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../invoice_factory.dart';
import 'service_listing_view.dart';

abstract class ServiceListingProtocol extends ServiceListingViewModelProtocol {
  void Function(Invoice invoice)? onTapNextStep;
  void Function(String error)? onFailureGetServices;

  void getServices();
}

class ServiceListingViewController extends StatefulWidget {
  final ServiceListingProtocol viewModel;

  const ServiceListingViewController({super.key, required this.viewModel});

  @override
  State<ServiceListingViewController> createState() => _ServiceListingViewControllerState();
}

class _ServiceListingViewControllerState extends State<ServiceListingViewController> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.getServices();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return ServiceListingView(viewModel: widget.viewModel);
  }

  void _bind() {
    final l10n = Localize.instance.l10n;

    widget.viewModel.onTapNextStep = (invoice) {
      final arguments = EditableFormArgument<Invoice>(value: invoice, isEditable: false);

      Navigator.pushNamed(context, InvoiceFactory.invoiceAmountRoute, arguments: arguments);
    };

    widget.viewModel.onFailureGetServices = (error) {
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
  }
}
