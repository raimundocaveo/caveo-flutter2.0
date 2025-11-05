import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../models/editable_form_arguments.dart';
import '../../../shared/models/servico_model.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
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
        showDefaultBottomSheet(
                  context: context,                        

          title: l10n.alertTryAgainLaterTitle,
          iconPath: Constants.icRedClosePath,
          message: error,
          cancelButtonLabel: l10n.closeLabel,
          onTapCancelButton: context.pop,
        );
      }
    };
  }
}
