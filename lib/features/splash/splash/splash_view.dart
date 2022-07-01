import 'package:flutter/material.dart';

import '../../../support/utils/constants.dart';

abstract class SplashViewModelProtocol {
  void verifyVersion(BuildContext context);
  void verifyFirstAcess(BuildContext context);
}

class SplashView<ViewModel extends SplashViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const SplashView({Key key, @required this.viewModel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Center(child: Image.asset(Constants.caveoIconPath)),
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
      ),
    );
  }
}
