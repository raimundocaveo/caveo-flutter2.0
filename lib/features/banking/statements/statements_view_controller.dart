import 'package:flutter/widgets.dart';

import '../../../config/router/app_router.dart';
import '../banking_factory.dart';
import 'statements_view.dart';

abstract class StatementsProtocol extends StatementsViewModelProtocol {
  void Function(String transactionKey)? onTapTax;
  void loadContent();
}

class StatementsViewController<ViewModel extends StatementsProtocol>
    extends StatefulWidget {
  final ViewModel viewModel;

  const StatementsViewController({super.key, required this.viewModel});

  @override
  State<StatementsViewController> createState() =>
      _StatementsViewControllerState();
}

class _StatementsViewControllerState extends State<StatementsViewController>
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
    return StatementsView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.loadContent();

    widget.viewModel.onTapTax = (String transactionKey) {
      Navigator.pushNamed(
        context,
        BankingFactory.statementDetailsRoute,
        arguments: transactionKey,
      );
    };
  }
}
