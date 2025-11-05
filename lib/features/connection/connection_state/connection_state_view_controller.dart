import 'package:flutter/material.dart';

import '../../../config/router/routes/auth_routes.dart';
import 'connection_state_view.dart';

abstract class ConnectionStateProtocol
    extends ConnectionStateViewModelProtocol {
  void Function()? goToSplashScreen;
}

class ConnectionStateViewController extends StatefulWidget {
  final ConnectionStateProtocol viewModel;

  const ConnectionStateViewController({super.key, required this.viewModel});

  @override
  State<ConnectionStateViewController> createState() =>
      _ConnectionStateViewControllerState();
}

class _ConnectionStateViewControllerState
    extends State<ConnectionStateViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return ConnectionStateView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.goToSplashScreen = () {
      const SplashRoute().push(context);
    };
  }
}
