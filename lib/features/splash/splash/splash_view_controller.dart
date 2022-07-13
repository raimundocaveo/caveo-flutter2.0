import 'package:flutter/material.dart';

import '../../../shared/screens/auth/login.dart';
import '../../../shared/screens/home/main_view.dart';
import '../../../shared/screens/onboarding/onboarding.dart';
import '../../../support/components/update_dialog.dart';
import 'splash_view.dart';

abstract class SplashProtocol extends SplashViewModelProtocol {
  void Function(String error) onFailureGetMinimumVersion;
  void Function(bool needToUpdate) onSuccessGetMinimumVersion;
  void Function(bool isFirstAccess) onFinishedGetIsFirstAccess;
  void Function(bool isAuthenticated) onFinishedGetIsAuthenticated;

  void updateToNewerVersion();
  void verifyIfNeedToUpdate();
  void verifyIfIsFirstAccess(BuildContext context);
  void verifyIfUserIsAuthenticated(BuildContext context);
}

class SplashViewController<ViewModel extends SplashProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  static const String route = '/splash';

  const SplashViewController({Key key, @required this.viewModel}) : super(key: key);

  @override
  State<SplashViewController> createState() => _SplashViewControllerState();
}

class _SplashViewControllerState extends State<SplashViewController> {
  @override
  void initState() {
    _bind();
    widget.viewModel.verifyIfNeedToUpdate();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SplashView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onSuccessGetMinimumVersion = (needToUpdate) {
      if (needToUpdate) {
        _showNeedToUpdateAlert();
      } else {
        widget.viewModel.verifyIfUserIsAuthenticated(context);
      }
    };

    widget.viewModel.onFailureGetMinimumVersion = (_) {
      _showErrorDialog();
    };

    widget.viewModel.onFinishedGetIsFirstAccess = (isFirstAccess) {
      if (isFirstAccess) {
        _pushReplacementTo(const Onboarding());
      } else {
        _pushReplacementTo(const Login());
      }
    };

    widget.viewModel.onFinishedGetIsAuthenticated = (isAuthenticated) {
      if (isAuthenticated) {
        _pushReplacementTo(const MainView());
      } else {
        widget.viewModel.verifyIfIsFirstAccess(context);
      }
    };
  }

  void _pushReplacementTo(StatefulWidget page) {
    final route = MaterialPageRoute(builder: (_) => page);

    Navigator.pushReplacement(context, route);
  }

  void _showNeedToUpdateAlert() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => UpdateDialog(action: widget.viewModel.updateToNewerVersion),
    );
  }

  void _showErrorDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text('Atenção'),
          content: const Text(
            'Não foi possível estabelecer uma conexão com os nossos servidores. Tente novamente mais tarde',
          ),
          actions: [
            TextButton(
              child: const Text('Ok'),
              onPressed: () {
                Navigator.pop(context);
                widget.viewModel.verifyIfUserIsAuthenticated(context);
              },
            ),
          ],
        );
      },
    );
  }
}
