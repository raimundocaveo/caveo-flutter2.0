import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../../config/router/app_router.dart';
import '../../../config/router/routes/home_routes.dart';
import '../../home/home_factory.dart';
import 'pay_taxes_confirmation_view.dart';

abstract class PayTaxesConfirmationProtocol
    extends PayTaxesConfirmationViewModelProtocol {
  void Function()? onTapContinue;

  void loadContent();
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
    extends State<PayTaxesConfirmationViewController>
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
    AppRouter.routeObserver.unsubscribe(this);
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
    AppRouter.routeObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void didPopNext() {
    widget.viewModel.loadContent();
  }

  @override
  Widget build(BuildContext context) {
    return PayTaxesConfirmationView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapContinue = () {
      const HomeRoute().go(context);
    };

    widget.viewModel.loadContent();
  }
}
