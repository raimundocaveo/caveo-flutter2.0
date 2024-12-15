import 'package:flutter/widgets.dart';

import '../../../shared/caveo_app.dart';
import '../banking_factory.dart';
import 'pay_taxes_view.dart';

abstract class PayTaxesProtocol extends PayTaxesViewModelProtocol {
  void Function()? onTapContinue;

  void loadContent();
}

class PayTaxesViewController<ViewModel extends PayTaxesProtocol>
    extends StatefulWidget {
  final ViewModel viewModel;

  const PayTaxesViewController({super.key, required this.viewModel});

  @override
  State<PayTaxesViewController> createState() => _PayTaxesViewControllerState();
}

class _PayTaxesViewControllerState extends State<PayTaxesViewController>
    with WidgetsBindingObserver, RouteAware {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _bind();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      widget.viewModel.loadContent();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void didPopNext() {
    widget.viewModel.loadContent();
  }

  @override
  Widget build(BuildContext context) {
    return PayTaxesView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapContinue = () {
      Navigator.pushNamed(
        context, 
        BankingFactory.payTaxesConfirmationRoute,
        arguments: {
          'IsMultiple': true,
        },
      );
    };

    widget.viewModel.loadContent();
  }
}
