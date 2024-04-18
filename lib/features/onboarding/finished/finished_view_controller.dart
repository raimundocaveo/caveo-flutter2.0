import 'package:flutter/material.dart';

import '../../home/home_factory.dart';
import '../../scheduling/di/scheduling_factory.dart';
import 'finished_view.dart';

abstract class FinishedProtocol extends FinishedViewModelProtocol {
  void Function()? goToSchedulingCertificate;
  void Function()? onTapCompletedForm;
}

class FinishedViewController<ViewModel extends FinishedProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const FinishedViewController({super.key, required this.viewModel});

  @override
  State<FinishedViewController> createState() => _FinishedViewControllerState();
}

class _FinishedViewControllerState extends State<FinishedViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return FinishedView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.goToSchedulingCertificate = () {
      Navigator.pushReplacementNamed(context, SchedulingFactory.schedulingHomeRoute);
    };

    widget.viewModel.onTapCompletedForm = () {
      Navigator.pushReplacementNamed(context, HomeFactory.route);
    };
  }
}
