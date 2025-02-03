import 'package:flutter/material.dart';

import '../../../shared/caveo_app.dart';
import '../../../shared/utils/loading_notifier.dart';
import 'pix_key_registration_view.dart';

abstract class PixKeyRegistrationProtocol extends PixKeyRegistrationViewModelProtocol {
  void loadContent();
  
  @override
  LoadingNotifier get loadingNotifier;
}

class PixKeyRegistrationViewController<ViewModel extends PixKeyRegistrationProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const PixKeyRegistrationViewController({super.key, required this.viewModel});

  @override
  State<PixKeyRegistrationViewController> createState() => _PixKeyRegistrationViewControllerState();
}

class _PixKeyRegistrationViewControllerState extends State<PixKeyRegistrationViewController> with WidgetsBindingObserver, RouteAware {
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
    return PixKeyRegistrationView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.loadContent();
  }
}
