import 'package:flutter/material.dart';

import '../../../shared/screens/home/main_view.dart';
import 'finished_view.dart';

abstract class FinishedProtocol extends FinishedViewModelProtocol {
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
    widget.viewModel.onTapCompletedForm = () {
      Navigator.pushReplacementNamed(context, MainView.route);
    };
  }
}
