import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../support/utils/event_trigger.dart';
import '../di/scheduling_factory.dart';
import 'scheduling_home_view.dart';

abstract class SchedulingHomeProtocol extends SchedulingHomeViewModelProtocol {
  void Function()? goToSchedulingInfo;
}

class SchedulingHomeViewController extends StatefulWidget {
  final SchedulingHomeProtocol viewModel;

  const SchedulingHomeViewController({super.key, required this.viewModel});

  @override
  State<SchedulingHomeViewController> createState() => _SchedulingHomeViewControllerState();
}

class _SchedulingHomeViewControllerState extends State<SchedulingHomeViewController> {
  @override
  void initState() {
    super.initState();
    EventTrigger.triggerEvent(event: Event.iniciouAgendamentoAssinaturaDigital);
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return SchedulingHomeView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.goToSchedulingInfo = () {
      context.push(SchedulingFactory.schedulingInfoRoute);
    };
  }
}
