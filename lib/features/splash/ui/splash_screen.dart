import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

import 'package:provider/provider.dart';
import 'package:result_command/result_command.dart';
import '../../../domain/entities/user.entity.dart';
import '../../../support/utils/tracking_handler.dart';

import '../../app_informations/data/model/required_version_response.dart';
import '../../connection/di/connection_factory.dart';
import '../../force_update/force_update_factory.dart';
import '../view_model/splash_viewmodel.dart';
import 'splash_animation_widget.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late SplashViewModel viewModel;

  @override
  void initState() {
    FlutterNativeSplash.remove();
    super.initState();

    viewModel = Provider.of<SplashViewModel>(context, listen: false);

    viewModel.isAuthenticatedUserCommand.addListener(() async {
      await Future.delayed(const Duration(milliseconds: 1500));
      await _listenable();
    });

    viewModel.isForceUpdateCommand.addListener(_listenableForceUpdate);

    viewModel.isForceUpdateCommand.execute();

    _handleAnimation();
  }

  Future<void> _listenableForceUpdate() async {
    if (viewModel.isForceUpdateCommand.isFailure) {
      await Navigator.pushReplacementNamed(context, ConnectionFactory.route);
    }

    await _handleForceUpdate();
  }

  Future<void> _handleForceUpdate() async {
    if (viewModel.isForceUpdateCommand.isSuccess) {
      final isForceUpdate =
          viewModel.isForceUpdateCommand.value as SuccessCommand<bool>;

      if (isForceUpdate.value) {
        await viewModel.isAuthenticatedUserCommand.execute();
      } else {
        await Navigator.pushReplacementNamed(context, ForceUpdateFactory.route);
      }
    }
  }

  Future<void> handleFallbackPage() async {
    if (ModalRoute.of(context)?.settings.name != '/welcome') {
      await Navigator.pushReplacementNamed(context, '/welcome');
    }
  }

  Future<void> _listenable() async {
    try {
      await TrackingHandler.initTrackingRequest(context);

      if (!mounted) return;

      if (viewModel.isAuthenticatedUserCommand.isFailure) {
        await handleFallbackPage();
      }

      if (viewModel.isAuthenticatedUserCommand.isSuccess) {
        final result = viewModel.isAuthenticatedUserCommand.value
            as SuccessCommand<LoggedUser>;
        await viewModel.redirectPageUseCase.execute(result.value);
      }
    } on Exception catch (_) {
      if (!mounted) return;
      await handleFallbackPage();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
    viewModel.isAuthenticatedUserCommand.removeListener(_listenable);
    viewModel.isForceUpdateCommand.removeListener(_listenableForceUpdate);
  }

  void _handleAnimation() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SplashAnimationWidget());
  }
}
