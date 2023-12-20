import 'package:flutter/material.dart';

import '../../home/home_factory.dart';
import 'scheduling_done_view.dart';

abstract class SchedulingDoneProtocol extends SchedulingDoneViewModelProtocol {
  void Function()? goToHome;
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
    widget.viewModel.goToHome = () {
      Navigator.popUntil(context, ModalRoute.withName(HomeFactory.route));
    };
  }
}
