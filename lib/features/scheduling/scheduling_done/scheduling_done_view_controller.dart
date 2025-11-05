import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../support/utils/event_trigger.dart';
import '../../menu/registration_steps/registration_steps_view_controller.dart';
import 'scheduling_done_view.dart';

abstract class SchedulingDoneProtocol extends SchedulingDoneViewModelProtocol {
  void Function()? onTapRegistrationSteps;
}

class SchedulingDoneViewController extends StatefulWidget {
  final SchedulingDoneProtocol viewModel;

  const SchedulingDoneViewController({super.key, required this.viewModel});

  @override
  State<SchedulingDoneViewController> createState() => _SchedulingDoneViewControllerState();
}

class _SchedulingDoneViewControllerState extends State<SchedulingDoneViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return SchedulingDoneView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapRegistrationSteps = () {
      EventTrigger.triggerEvent(event: Event.visualizouProgressoSituacaoCadastro);

      context.push(RegistrationStepsViewController.route);
    };
  }
}
