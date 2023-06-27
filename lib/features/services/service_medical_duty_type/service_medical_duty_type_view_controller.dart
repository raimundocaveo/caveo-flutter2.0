import 'package:flutter/material.dart';

import '../../../shared/models/servico_model.dart';
import '../../../shared/screens/forms/servico/servico_observacao_form.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../../../support/utils/localize.dart';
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
        showDefaultDialog(
          content: error,
          headTitle: l10n.alertTryAgainLaterTitle,
        );
      }
    };

    widget.viewModel.onTapTypeDuty = (Servico service) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ServicoObservacaoForm(servico: service),
        ),
      );
    };
  }
}
