import 'package:flutter/material.dart';
// ...existing code...
import '../widgets/splash_animation_widget.dart';
import 'splash_view_controller.dart';

// ...existing code...

class SplashView extends StatefulWidget {
  final SplashProtocol viewModel;

  const SplashView({super.key, required this.viewModel});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _handleAnimation();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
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
