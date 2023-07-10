import 'package:flutter/material.dart';

import '../../../models/client.dart';
import '../../../models/editable_form_arguments.dart';
import '../../../shared/models/servico_model.dart';
import '../../../support/enums/nav_client_flow.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../../client_flow/client_flow_factory.dart';
import '../../home/home_factory.dart';
import '../di/service_factory.dart';
import 'service_review_view.dart';

abstract class ServiceReviewProtocol extends ServiceReviewViewModelProtocol {
  void Function()? onCreationSucces;
  void Function(String error)? onFailure;

  Future<DateTime?> Function()? onTapEditDate;
  void Function({
    required EditableFormArgument<Servico> serviceArguments,
    required Function(Client client) onClientSelected,
  })? onTapEditHospital;

  void Function({
    required EditableFormArgument<Servico> serviceArguments,
    required void Function(String color) onColorSelected,
  })? onTapEditColor;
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
      Navigator.of(context).popUntil((route) {
        final routeName = route.settings.name;
        return routeName == ServiceFactory.serviceListRoute || routeName == HomeFactory.route;
      });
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
        helpText: (widget.viewModel.l10n.defaultDatePickerHint),
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(2020),
        lastDate: DateTime(2030),
      );
      return datetime;
    };

    widget.viewModel.onTapEditHospital = ({
      required EditableFormArgument<Servico> serviceArguments,
      required dynamic Function(Client client) onClientSelected,
    }) async {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ClientFlowFactory.selectClient(
            onSelected: (client) {
              onClientSelected(client);
              Navigator.of(context).pop();
            },
            pageTitle: widget.viewModel.l10n.homeViewServicesLabel,
            navigation: NavClientFlow.clientSelect,
          ),
        ),
      );
    };

    widget.viewModel.onTapEditColor = (({
      required EditableFormArgument<Servico> serviceArguments,
      required void Function(String color) onColorSelected,
    }) async {
      final color = await Navigator.of(context).pushNamed(
        ServiceFactory.selectColorRoute,
        arguments: serviceArguments,
      );

      onColorSelected(color as String);
    });
  }
}
