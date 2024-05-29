import 'nps_view.dart';
import 'use_cases/send_nps_use_case.dart';

class NpsViewModel extends NpsProtocol {
  double _npsValue = 0;

  final SendNpsUseCaseProtocol sendNpsUseCase;

  NpsViewModel({required this.sendNpsUseCase});

  @override
  double get npsValue => _npsValue;

  @override
  void onNpsChanged(double value) {
    _npsValue = value;
    notifyListeners();
  }
}
