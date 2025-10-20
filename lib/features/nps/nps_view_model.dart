import 'package:flutter/material.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../localization/localization.dart';
import '../../support/utils/event_trigger.dart';
import 'model/nps_arguments.dart';
import 'model/nps_request.dart';
import 'nps_view.dart';
import 'use_cases/send_nps_use_case.dart';

class NpsViewModel extends NpsProtocol {
  String? _comment;
  String _npsErrorText = '';

  double _npsValue = 0;

  bool _hasNotAnswered = true;
  bool _isLoading = false;
  bool _isNotFirstPage = false;

  final _pageScrollController = PageController();

  final Localization l10n;
  final NpsArguments npsArguments;
  final SendNpsUseCaseProtocol sendNpsUseCase;

  NpsViewModel({
    required this.l10n,
    required this.npsArguments,
    required this.sendNpsUseCase,
  }) {
    _sendNpsEvent(Event.visualizouSolicitacaoNps);
  }

  @override
  double get npsValue => _npsValue;

  @override
  String get npsErrorText => _npsErrorText;

  @override
  bool get isLoading => _isLoading;

  @override
  bool get hasNotAnswered => _hasNotAnswered;

  @override
  bool get isNotFirstPage => _isNotFirstPage;

  @override
  PageController? get pageScrollController => _pageScrollController;

  @override
  void didTapBack() {
    if (_isNotFirstPage) {
      _isNotFirstPage = false;
      _pageScrollController.previousPage(
        duration: Durations.medium2,
        curve: Curves.easeInOut,
      );
      notifyListeners();
    }
  }

  @override
  void onNpsChanged(double value) {
    _npsValue = value;
    _hasNotAnswered = false;
    _npsErrorText = '';
    notifyListeners();
  }

  @override
  void onCommentChanged(String comment) {
    _comment = comment;
  }

  @override
  void didTapAccept() {
    _isNotFirstPage = true;
    _pageScrollController.nextPage(
      duration: Durations.medium2,
      curve: Curves.easeInOut,
    );

    _sendNpsEvent(Event.visualizouFormularioNps);

    notifyListeners();
  }

  @override
  void didTapRefuse() {
    if (_isLoading) return;

    _sendNpsEvent(Event.clicouEmTooltip);

    _setLoading(true);

    final npsRequest = NpsRequest(
      hasAnswered: false,
      id: npsArguments.nps.id,
      userId: npsArguments.userId,
      type: npsArguments.nps.type,
    );

    _sendNps(npsRequest);
  }

  @override
  void didTapSend() {
    if (_isLoading) return;
    if (_isNpsInvalid) return;

    _sendNpsEvent(Event.enviouRespostaNps);

    _setLoading(true);

    final npsRequest = NpsRequest(
      hasAnswered: true,
      id: npsArguments.nps.id,
      userId: npsArguments.userId,
      type: npsArguments.nps.type,
      comment: _comment,
      value: _npsValue.toInt(),
    );

    _sendNps(npsRequest);
  }

  void _sendNps(NpsRequest npsRequest) {
    sendNpsUseCase.execute(
      npsRequest: npsRequest,
      success: () {
        onSuccess?.call();
        _setLoading(false);
      },
      failure: (error) async {
                await Sentry.captureException(error);
        onFailure?.call(error.description);
        _setLoading(false);
      },
    );
  }

  void _setLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  bool get _isNpsInvalid {
    if (_hasNotAnswered == true) {
      _npsErrorText = l10n.npsCommentInputError;
      notifyListeners();
      return true;
    }
    return false;
  }

  void _sendNpsEvent(Event event) {
    EventTrigger.triggerEvent(
      event: event,
      parameters: {
        'tipo': npsArguments.nps.type,
      },
    );
  }
}
