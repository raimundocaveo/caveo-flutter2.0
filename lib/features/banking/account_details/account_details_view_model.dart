import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../shared/components/toast.dart';
import '../../../shared/utils/loading_notifier.dart';
import '../../home/home_factory.dart';

class AccountDetailsViewModel extends ChangeNotifier {
  AccountDetailsViewModel();

  final LoadingNotifier loadingNotifier = LoadingNotifier();

  bool get isLoading => loadingNotifier.getLoadingState('page_loader');

  Future<void> loadContent() async {
    loadingNotifier.setLoadingState('page_loader', true);

    await Future.delayed(const Duration(seconds: 2));

    loadingNotifier.setLoadingState('page_loader', false);
  }

  Future<void> copyPixKey(BuildContext context) async {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    await Clipboard.setData(const ClipboardData(text: '1234567890'));

    if(!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      ToastAlerts.successMessage(message: 'Chave copiada com sucesso!'),
    );
  }

  Future<void> onNextPressed(BuildContext context) async {
    if(!context.mounted) return;
    
    Navigator.of(context).popUntil((route) => HomeFactory.route == route.settings.name);
  }
}
