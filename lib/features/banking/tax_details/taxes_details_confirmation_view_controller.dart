import 'package:flutter/widgets.dart';

import '../banking_factory.dart';
import 'taxes_details_confirmation_view.dart';

abstract class TaxDetailProtocol extends TaxDetailViewModelProtocol {
  void Function()? onTapContinue;
}

class TaxDetailViewController<ViewModel extends TaxDetailProtocol>
    extends StatefulWidget {
  final ViewModel viewModel;

  const TaxDetailViewController({super.key, required this.viewModel});

  @override
  State<TaxDetailViewController> createState() =>
      _TaxDetailViewControllerState();
}

class _TaxDetailViewControllerState extends State<TaxDetailViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return TaxDetailView(viewModel: widget.viewModel);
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
