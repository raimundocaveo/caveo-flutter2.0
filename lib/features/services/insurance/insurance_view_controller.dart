import 'package:flutter/material.dart';

import '../../../models/editable_form_arguments.dart';
import '../../../shared/models/servico_model.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../../../support/utils/localize.dart';
import '../di/service_factory.dart';
import 'insurance_view.dart';

abstract class InsuranceProtocol extends InsuranceViewModelProtocol {
  void Function(Servico service)? onTapInsurance;
  void Function(String error)? onFailureGetInsurance;
  void loadContent();
}

class InsuranceViewController extends StatefulWidget {
  final InsuranceProtocol viewModel;

  const InsuranceViewController({super.key, required this.viewModel});

  @override
  State<InsuranceViewController> createState() => _InsuranceViewControllerState();
}

class _InsuranceViewControllerState extends State<InsuranceViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.loadContent();
  }

  @override
  Widget build(BuildContext context) {
    return InsuranceView(viewModel: widget.viewModel);
  }

  void _bind() {
    final l10n = Localize.instance.l10n;

    widget.viewModel.onTapInsurance = (service) {
      final serviceArgument = EditableFormArgument(value: service);
      Navigator.of(context).pushNamed(ServiceFactory.serviceObservationRoute, arguments: serviceArgument);
    };

    widget.viewModel.onFailureGetInsurance = (error) {
      if (mounted) {
        showDefaultDialog(
          content: error,
          headTitle: l10n.alertTryAgainLaterTitle,
        );
      }
    };
  }
}
