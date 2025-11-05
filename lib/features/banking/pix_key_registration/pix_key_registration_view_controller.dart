import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../config/router/app_router.dart';
import '../../../shared/utils/loading_notifier.dart';
import 'pix_key_registration_view.dart';

abstract class PixKeyRegistrationProtocol extends PixKeyRegistrationViewModelProtocol {
  void loadContent();
  void cancelPolling();
  
  @override
  LoadingNotifier get loadingNotifier;

  void Function({ required num total, required String pixKey, required String documentNumber })? onAuthorizedPress;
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
    widget.viewModel.cancelPolling();
    AppRouter.routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      widget.viewModel.loadContent();
    } else if (state == AppLifecycleState.inactive || state == AppLifecycleState.paused) {
      // Cancel polling when the app goes into the background
      widget.viewModel.cancelPolling();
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
    return PixKeyRegistrationView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.loadContent();

    widget.viewModel.onAuthorizedPress = ({ required num total, required String pixKey, required String documentNumber }) async {
      await context.pushNamed(
        'pixKeyRegistration',
        extra: {
          'amount': total,
          'pixKey': pixKey,
          'documentNumber': documentNumber,
        },
      );
    };
  }
}
