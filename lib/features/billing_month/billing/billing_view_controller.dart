import 'package:flutter/material.dart';

import '../../../support/utils/localize.dart';
import 'billing_view.dart';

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
    _bind();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BillingMonthView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapDownloadFile = () {
      final snackbar = SnackBar(content: Text(Localize.instance.l10n.functionalityUnderDevelopment));
      ScaffoldMessenger.of(context).showSnackBar(snackbar);
    };
  }
}
