import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../di/scheduling_factory.dart';
import 'scheduling_info_view.dart';

abstract class SchedulingInfoViewProtocol extends SchedulingInfoViewModelProtocol {
  void Function()? goToSchedulingDate;
}

class SchedulingInfoViewController extends StatefulWidget {
  final SchedulingInfoViewProtocol viewModel;

  const SchedulingInfoViewController({super.key, required this.viewModel});

  @override
  State<SchedulingInfoViewController> createState() => _SchedulingInfoViewControllerState();
}

class _SchedulingInfoViewControllerState extends State<SchedulingInfoViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return SchedulingInfoView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.goToSchedulingDate = () {
      context.push(SchedulingFactory.schedulingDateRoute);
    };
  }
}
