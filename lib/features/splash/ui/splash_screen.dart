import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

import 'package:provider/provider.dart';
import '../../../support/utils/tracking_handler.dart';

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

    viewModel.isAuthenticatedUserCommand.execute();

    viewModel.isAuthenticatedUserCommand.addListener(() async {
      await Future.delayed(const Duration(milliseconds: 1500));
      await _listenable();
    });

    _handleAnimation();
  }

  Future<void> _listenable() async {
    await TrackingHandler.initTrackingRequest(context);
    if (!mounted) return;

    if (viewModel.isAuthenticatedUserCommand.isFailure) {
      await Navigator.pushReplacementNamed(context, '/welcome');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
    viewModel.isAuthenticatedUserCommand.removeListener(_listenable);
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
