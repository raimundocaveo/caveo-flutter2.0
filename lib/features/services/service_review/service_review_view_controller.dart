import 'package:flutter/material.dart';

import '../../../models/editable_form_arguments.dart';
import '../../../shared/models/servico_model.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../di/service_factory.dart';
import 'service_review_view.dart';

abstract class ServiceReviewProtocol extends ServiceReviewViewModelProtocol {
  void Function()? onCreationSucces;
  void Function(String error)? onFailure;

  Future<DateTime?> Function()? onTapEditDate;
  void Function(EditableFormArgument<Servico> serviceArguments)? onTapEditHospital;
  void Function(EditableFormArgument<Servico> serviceArguments)? onTapEditColor;
}

class ServiceReviewViewController extends StatefulWidget {
  final ServiceReviewProtocol viewModel;
  const ServiceReviewViewController({super.key, required this.viewModel});

  @override
  State<StatefulWidget> createState() => _ServiceReviewViewController();
}

class _ServiceReviewViewController extends State<ServiceReviewViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return ServiceReviewView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onCreationSucces = () {
      Navigator.of(context).popUntil(ModalRoute.withName(ServiceFactory.serviceListRoute));
    };

    widget.viewModel.onFailure = (error) {
      if (mounted) {
        showDefaultDialog(
          content: error,
          headTitle: widget.viewModel.l10n.alertTryAgainLaterTitle,
        );
      }
    };

    widget.viewModel.onTapEditDate = () async {
      final datetime = showDatePicker(
        locale: const Locale('pt'),
        helpText: ('Confirme a data'),
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(2020),
        lastDate: DateTime(2030),
      );
      return datetime;
    };

    widget.viewModel.onTapEditHospital = (EditableFormArgument<Servico> serviceArguments) async {
      final result = await Navigator.of(context).pushNamed(
        ServiceFactory.patientRoute,
        arguments: serviceArguments.value,
      );
      // TODO: navigate and get result, will probably have to change the whole flow
    };
  }
}
