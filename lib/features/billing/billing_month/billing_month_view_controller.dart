import 'package:flutter/material.dart';

import 'billing_month_view.dart';

abstract class BillingMonthProtocol extends BillingMonthViewModelProtocol {
  void Function() onTapDownloadFile;
}

class BillingMonthViewController<ViewModel extends BillingMonthProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  static const String route = '/billing';

  const BillingMonthViewController({Key key, this.viewModel}) : super(key: key);

  @override
  State<BillingMonthViewController> createState() => _BillingMonthViewControllerState();
}

class _BillingMonthViewControllerState extends State<BillingMonthViewController> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BillingMonthView(viewModel: widget.viewModel);
  }
}
