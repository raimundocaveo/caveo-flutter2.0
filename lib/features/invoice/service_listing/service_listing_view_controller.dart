import 'package:flutter/material.dart';

import '../../../shared/models/fatura_model.dart';
import '../../../shared/screens/forms/fatura/fatura_valor_form.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../../../support/utils/localize.dart';
import 'service_listing_view.dart';

abstract class ServiceListingProtocol extends ServiceListingViewModelProtocol {
  void Function(Fatura invoice)? onTapNextStep;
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
      Navigator.push(context, MaterialPageRoute(
        builder: (_) {
          return FaturaValorForm(fatura: invoice);
        },
      ));
    };

    widget.viewModel.onFailureGetServices = (error) {
      if (mounted) {
        showDefaultDialog(
          content: error,
          headTitle: l10n.alertTryAgainLaterTitle,
        );
      }
    };
  }
}
