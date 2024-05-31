import 'model/nps_request.dart';
import 'nps_view.dart';
import 'use_cases/send_nps_use_case.dart';

class NpsViewModel extends NpsProtocol {
  String? _comment;
  String _npsErrorText = '';

  double _npsValue = 0;

  bool _hasNotAnswered = true;
  bool _isLoading = false;

  final SendNpsUseCaseProtocol sendNpsUseCase;

  NpsViewModel({required this.sendNpsUseCase});

  @override
  double get npsValue => _npsValue;

  @override
  String get npsErrorText => _npsErrorText;

  @override
  bool get isLoading => _isLoading;

  @override
  bool get hasNotAnswered => _hasNotAnswered;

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
  void didTapSend() {
    if (_isLoading) return;
    if (_isNpsInvalid) return;

    _setLoading(true);

    final npsRequest = NpsRequest(
      value: _npsValue.toInt(),
      comment: _comment,
    );

    sendNpsUseCase.execute(
      npsRequest: npsRequest,
      success: () {
        onSuccess?.call();
        _setLoading(false);
      },
      failure: (error) {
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
    if (_hasNotAnswered = true && _npsValue == 0) {
      _npsErrorText = '* Dê uma nota para a Caveo';
      notifyListeners();
      return true;
    }
    return false;
  }
}
