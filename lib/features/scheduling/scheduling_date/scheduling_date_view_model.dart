import '../models/scheduling_request.dart';
import '../use_cases/save_scheduling_use_case.dart';
import 'scheduling_date_view_controller.dart';

class SchedulingDateViewModel extends SchedulingDateProtocol {
  bool _isLoading = false;
  String? _date;
  String? _period;

  final SaveSchedulingUseCaseProtocol saveSchedulingUseCase;

  SchedulingDateViewModel({required this.saveSchedulingUseCase});

  @override
  String? get period => _period;

  @override
  String? get date => _date;

  @override
  bool get isDisabled {
    final date = _date?.isEmpty ?? true;
    final period = _period?.isEmpty ?? true;

    return date || period;
  }

  @override
  bool get isLoading => _isLoading;

  @override
  void didTapNextStep() {
    _saveScheduling();
  }

  @override
  void didTapPreviousFormStep() {
    onTapPreviousFormStep?.call();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  @override
  void didTapDatePicker() {
    onTapDatePicker?.call();
  }

  @override
  void setDateOption(String date) {
    _date = date;
    notifyListeners();
  }

  @override
  void didTapPeriodPicker(String? value) {
    _period = value;
    notifyListeners();
  }

  void _saveScheduling() {
    final scheduling = SchedulingRequest(
      date: _date,
      period: _period,
      hasScheduling: true,
    );

    _setLoading(true);

    saveSchedulingUseCase.execute(
      schedulingRequest: scheduling,
      success: () {
        _setLoading(false);
      },
      failure: (_) {
        _setLoading(false);
      },
    );
  }
}
