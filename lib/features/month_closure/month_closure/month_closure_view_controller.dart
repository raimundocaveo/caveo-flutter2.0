import 'package:flutter/src/widgets/framework.dart';

import 'month_closure_view.dart';

abstract class MonthClosureProtocol extends MonthClosureViewModelProtocol {
  void getMonthClosure();
}

class MonthClosureViewController<ViewModel extends MonthClosureProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const MonthClosureViewController({super.key, required this.viewModel});

  @override
  State<MonthClosureViewController> createState() => _MonthClosureViewControllerState();
}

class _MonthClosureViewControllerState extends State<MonthClosureViewController> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.getMonthClosure();
  }

  @override
  Widget build(BuildContext context) {
    return MonthClosureView(viewModel: widget.viewModel);
  }

  void _bind() {
    // TODO Implement next feature
  }
}
