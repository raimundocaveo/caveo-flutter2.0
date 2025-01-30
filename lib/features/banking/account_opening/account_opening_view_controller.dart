import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../shared/caveo_app.dart';
import '../../../shared/services/auth_service.dart';
import '../../../shared/utils/loading_notifier.dart';
import '../../../support/components/privacy_policy.dart';
import '../../../support/utils/localize.dart';
import '../../home/home_factory.dart';
import 'account_opening_view.dart';

abstract class AccountOpeningProtocol extends AccountOpeningViewModelProtocol {
  void loadContent();
  void cancelPolling();

  void Function()? onActiveAccount;
  void Function()? onSignContract;
  
  @override
  LoadingNotifier get loadingNotifier;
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

    widget.viewModel.onSignContract = () async {
      await showTermsOfServiceModal(context);
    };
  }

  Future<void> showTermsOfServiceModal(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      enableDrag: false,
      isDismissible: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      builder: (ctx) => PopScope(
        onPopInvoked: (didPop) {},
        child: PrivacyPolicy(
          icon: Icons.verified_user,
          title: Localize.instance.l10n.termsOfUsePrivacyPolicyTitle,
          onComplete: () async {
            await acceptTermsOfService(context);
            widget.viewModel.loadContent();
          },
        ),
      ),
    );
  }

  Future<void> acceptTermsOfService(BuildContext context) async {
    widget.viewModel.loadingNotifier.setLoadingState('terms_of_service_loader', true);

    try {
      final authService = Provider.of<AuthService>(context, listen: false);
      await authService.saveAcceptedTermsOfServiceBanking();
    } on DioException catch (e) {
      final message = e.response?.data['message'];

      await Sentry.captureException(
        message,
        stackTrace: e.stackTrace,
      );
    } finally {
      widget.viewModel.loadingNotifier.setLoadingState('terms_of_service_loader', false);
    }
  }
}
