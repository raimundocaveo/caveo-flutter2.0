import 'package:flutter/widgets.dart';

import '../../../shared/caveo_app.dart';
import '../../home/home_factory.dart';
import 'account_opening_view.dart';

abstract class AccountOpeningProtocol extends AccountOpeningViewModelProtocol {
  void loadContent();
  void cancelPolling();
  void Function()? onActiveAccount;
}

class AccountOpeningViewController<ViewModel extends AccountOpeningProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const AccountOpeningViewController({super.key, required this.viewModel});

  @override
  State<AccountOpeningViewController> createState() => _AccountOpeningViewControllerState();
}

class _AccountOpeningViewControllerState extends State<AccountOpeningViewController> with WidgetsBindingObserver, RouteAware {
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
    widget.viewModel.cancelPolling();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Reload content when the app comes back to the foreground
      widget.viewModel.loadContent();
    } else if (state == AppLifecycleState.inactive || state == AppLifecycleState.paused) {
      // Cancel polling when the app goes into the background
      widget.viewModel.cancelPolling();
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
    return AccountOpeningView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.loadContent();

    widget.viewModel.onActiveAccount = () {
      Navigator.of(context).popUntil(ModalRoute.withName(HomeFactory.route));
    };
  }
}
