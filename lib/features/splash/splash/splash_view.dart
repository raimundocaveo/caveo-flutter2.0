import 'package:flutter/material.dart';

import '../../../support/utils/constants.dart';

abstract class SplashViewModelProtocol {}

class SplashView<ViewModel extends SplashViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const SplashView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            end: Alignment.topRight,
            begin: Alignment.bottomLeft,
            colors: [
              Theme.of(context).primaryColor,
              Theme.of(context).colorScheme.secondary,
            ],
          ),
        ),
        child: Center(child: Image.asset(Constants.caveoIconPath)),
      ),
    );
  }
}
