import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_svg/svg.dart';

import '../../../design-system/tokens.dart';
import '../../../support/utils/constants.dart';
import '../widgets/splash_animation_widget.dart';

abstract class SplashViewModelProtocol {}

class SplashView extends StatefulWidget {
  final SplashViewModelProtocol viewModel;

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
