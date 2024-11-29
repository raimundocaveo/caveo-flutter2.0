import 'package:flutter/widgets.dart';

import '../banking_factory.dart';
import 'pay_taxes_view.dart';

abstract class PayTaxesProtocol extends PayTaxesViewModelProtocol {
  void Function()? onTapContinue;
}

class PayTaxesViewController<ViewModel extends PayTaxesProtocol>
    extends StatefulWidget {
  final ViewModel viewModel;

  const PayTaxesViewController({super.key, required this.viewModel});

  @override
  State<PayTaxesViewController> createState() => _PayTaxesViewControllerState();
}

class _PayTaxesViewControllerState extends State<PayTaxesViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return PayTaxesView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapContinue = () {
      Navigator.pushNamed(context, BankingFactory.payTaxesConfirmationRoute);
    };
  }
}
