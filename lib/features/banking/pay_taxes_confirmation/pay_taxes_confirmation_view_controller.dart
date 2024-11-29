import 'package:flutter/widgets.dart';

import '../banking_factory.dart';
import 'pay_taxes_confirmation_view.dart';

abstract class PayTaxesConfirmationProtocol
    extends PayTaxesConfirmationViewModelProtocol {
  void Function()? onTapContinue;
}

class PayTaxesConfirmationViewController<
    ViewModel extends PayTaxesConfirmationProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const PayTaxesConfirmationViewController(
      {super.key, required this.viewModel});

  @override
  State<PayTaxesConfirmationViewController> createState() =>
      _PayTaxesConfirmationViewControllerState();
}

class _PayTaxesConfirmationViewControllerState
    extends State<PayTaxesConfirmationViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return PayTaxesConfirmationView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapContinue = () {
      Navigator.popUntil(
        context,
        ModalRoute.withName(BankingFactory.listTaxesRoute),
      );
    };
  }
}
