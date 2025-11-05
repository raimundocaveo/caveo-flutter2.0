import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../models/editable_form_arguments.dart';
import '../../../shared/models/servico_model.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../di/service_factory.dart';
import 'service_medical_duty_type_view.dart';

abstract class ServiceDutyTypeProtocol extends ServiceDutyTypeViewModelProtocol {
  void Function(Servico service)? onTapTypeDuty;
  void Function(String error)? onFailureGetTypeDutyService;
  void loadContent();
}

class ServiceDutyTypeViewController<ViewModel extends ServiceDutyTypeProtocol> extends StatefulWidget {
  final ServiceDutyTypeProtocol viewModel;

  const ServiceDutyTypeViewController({super.key, required this.viewModel});

  @override
  State<StatefulWidget> createState() => _ServiceDutyTypeViewControllerState();
}

class _ServiceDutyTypeViewControllerState extends State<ServiceDutyTypeViewController> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.loadContent();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return ServiceDutyTypeView(viewModel: widget.viewModel);
  }

  void _bind() {
    final l10n = Localize.instance.l10n;

    widget.viewModel.onFailureGetTypeDutyService = (error) {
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

    widget.viewModel.onTapTypeDuty = (Servico service) {
      final serviceArgument = EditableFormArgument(value: service);
      Navigator.of(context).pushNamed(ServiceFactory.serviceObservationRoute, arguments: serviceArgument);
    };
  }
}
