import 'package:flutter/material.dart';

import '../../../shared/models/servico_model.dart';
import '../../../shared/screens/forms/servico/servico_observacao_form.dart';
import 'service_medical_duty_type_view.dart';

abstract class ServiceDutyTypeProtocol extends ServiceDutyTypeViewModelProtocol {
  void Function(Servico service)? onTapServiceDuty24Hours;
  void Function()? onTapServiceDuty12Hours;
  void Function()? onTapServiceDuty6Hours;
}

class ServiceDutyTypeViewController<ViewModel extends ServiceDutyTypeProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const ServiceDutyTypeViewController({super.key, required this.viewModel});

  @override
  State<StatefulWidget> createState() => _ServiceDutyTypeViewControllerState();
}

class _ServiceDutyTypeViewControllerState extends State<ServiceDutyTypeViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return ServiceDutyTypeView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapServiceDuty6Hours = () {};

    widget.viewModel.onTapServiceDuty12Hours = () {};

    widget.viewModel.onTapServiceDuty24Hours = (Servico service) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ServicoObservacaoForm(servico: service),
        ),
      );
    };
  }
}
