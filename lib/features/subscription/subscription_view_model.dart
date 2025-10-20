import 'package:sentry_flutter/sentry_flutter.dart';

import 'subscription_view_controller.dart';
import 'uses_case/subscription_verify_use_case.dart';
import 'uses_case/support_info_use_case.dart';

class SubscriptionViewModel extends SubscriptionProtocol {
  String _url = '';
  bool? _isLoading;

  @override
  final String? message;

  final SubscriptionVerifyUseCaseProtocol verifyUseCase;
  final SupportInfoUseCaseProtocol infoUseCase;

  SubscriptionViewModel({required this.infoUseCase, this.message, required this.verifyUseCase});

  @override
  bool get isLoading => _isLoading ?? false;

  @override
  void didTapPage() {
    onTapSignOut?.call();
  }

  @override
  void getWhatsAppNumber() {
    _changeLoadingStatus(true);

    infoUseCase.execute(
      success: (message) {
        _url = message.whatsAppNumber;
        _changeLoadingStatus(false);
      },
      failure: (error) async{
        await Sentry.captureMessage('Erro ao obter número de WhatsApp: ${error.description}');
        onFailure?.call(error.description);
        _changeLoadingStatus(false);
      },
    );
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  void didTapWhatsApp() {
    onTapWhatsApp?.call(_url);
  }

  @override
  bool get hasWhatsAppNumber => _url.isNotEmpty;
}
