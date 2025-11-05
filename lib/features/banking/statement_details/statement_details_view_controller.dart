import 'package:flutter/widgets.dart';

import '../../../config/router/app_router.dart';
import 'statement_details_view.dart';

abstract class StatementDetailsProtocol
    extends StatementDetailsViewModelProtocol {
  void loadContent();
}

class StatementDetailsViewController<ViewModel extends StatementDetailsProtocol>
    extends StatefulWidget {
  final ViewModel viewModel;

  const StatementDetailsViewController({super.key, required this.viewModel});

  @override
  State<StatementDetailsViewController> createState() =>
      _StatementsDetailsiewControllerState();
}

class _StatementsDetailsiewControllerState
    extends State<StatementDetailsViewController>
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
  }
}
