import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../config/router/routes/service_routes.dart';
import '../../../models/editable_form_arguments.dart';
import '../../../shared/models/servico_model.dart';
import 'select_color_medical_duty_view.dart';

abstract class SelectColorMedicalDutyProtocol extends SelectColorMedicalDutyViewModelProtocol {
  void Function(EditableFormArgument<Servico> service)? onTapServiceSummary;
}

class SelectColorMedicalDutyViewController<ViewModel extends SelectColorMedicalDutyProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const SelectColorMedicalDutyViewController({super.key, required this.viewModel});

  @override
  State<StatefulWidget> createState() => _SelectColorMedicalDutyViewControllerState();
}

class _SelectColorMedicalDutyViewControllerState extends State<SelectColorMedicalDutyViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return SelectColorMedicalDutyView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapServiceSummary = (EditableFormArgument<Servico> service) {
      if (service.isEditable) {
        context.pop(service.value.cor);
        return;
      }

      context.push(ServiceRoutes.serviceReview, extra: service);
    };
  }
}
