import 'package:flutter/widgets.dart';

import '../../../shared/caveo_app.dart';
import '../banking_factory.dart';
import 'taxes_details_confirmation_view.dart';

abstract class TaxDetailProtocol extends TaxDetailViewModelProtocol {
  void Function()? onTapContinue;

  void loadContent();
}

class TaxDetailViewController<ViewModel extends TaxDetailProtocol>
    extends StatefulWidget {
  final ViewModel viewModel;

  const TaxDetailViewController({super.key, required this.viewModel});

  @override
  State<TaxDetailViewController> createState() =>
      _TaxDetailViewControllerState();
}

class _TaxDetailViewControllerState extends State<TaxDetailViewController>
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
    return TaxDetailView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapContinue = () {
      Navigator.popUntil(
        context,
        ModalRoute.withName(BankingFactory.listTaxesRoute),
      );
    };

    widget.viewModel.loadContent();
  }
}
