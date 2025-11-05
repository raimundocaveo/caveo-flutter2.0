import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../models/client.dart';
import '../../../models/editable_form_arguments.dart';
import '../../../shared/models/empresa_model.dart';
import '../../../shared/models/servico_model.dart';
import '../../../shared/services/auth_service.dart';
import '../../../shared/utils/datetime_util.dart';
import '../../../support/components/dialog_confirmation_message.dart';
import '../../../support/enums/nav_client_flow.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/event_trigger.dart';
import '../../client_flow/client_flow_factory.dart';
import '../../home/home_factory.dart';
import '../di/service_factory.dart';
import 'service_review_view.dart';

abstract class ServiceReviewProtocol extends ServiceReviewViewModelProtocol {
  Empresa? enterprise;

  void Function()? onCreationSuccess;
  void Function()? onDeleteSuccess;
  void Function(String error)? onFailure;
  void Function({
    required ServicoStatus status,
    required VoidCallback onConfirm,
  })? onChangeStatus;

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
    EventTrigger.triggerEvent(event: Event.visualizouDetalheServico);

    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return ServiceReviewView(viewModel: widget.viewModel);
  }

  Future<void> _bind() async {
    final user = await context.read<AuthService>().myself();

    widget.viewModel.enterprise = user.enterprises?.firstOrNull;

    widget.viewModel.onCreationSuccess = () {
      Navigator.of(context).popUntil((route) {
        final routeName = route.settings.name;
        return routeName == ServiceFactory.serviceListRoute ||
            routeName == HomeFactory.route;
      });
    };

    widget.viewModel.onDeleteSuccess = () {
      // we should go back two routes
      Navigator.of(context).popUntil((route) {
        final routeName = route.settings.name;
        return routeName == ServiceFactory.serviceListRoute;
      });
    };

    widget.viewModel.onFailure = (error) {
      if (mounted) {
        showDefaultBottomSheet(
                  context: context,                        

          title: widget.viewModel.l10n.alertTryAgainLaterTitle,
          iconPath: Constants.icRedClosePath,
          message: error,
          cancelButtonLabel: widget.viewModel.l10n.closeLabel,
          onTapCancelButton: context.pop,
        );
      }
    };

    widget.viewModel.onTapEditDate = () async {
      final datetime = await showCalendarBottomSheet(
        firstDay: DateTime(2020),
        lastDay: DateTime.now().addYears(10),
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
              context.pop();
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

    widget.viewModel.onChangeStatus = ({required status, required onConfirm}) {
      showModalBottomSheet(
        context: context,
        backgroundColor: AppColors.transparent,
        builder: (_) => DialogConfirmMessage(
          title: widget.viewModel.l10n.servicesChangeServiceStatusLabel,
          image: Constants.imgPendingInvoice,
          textButtonCancel: widget.viewModel.l10n.cancelInputTitle,
          textButtonConfirm: widget.viewModel.l10n.confirmInputTitle,
          onPressed: () {
            onConfirm();
            context.pop();
          },
        ),
      );
    };
  }
}
