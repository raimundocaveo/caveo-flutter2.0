import 'package:flutter_gen/gen_l10n/localization.dart';

import '../models/scheduling_request.dart';
import '../use_cases/save_scheduling_use_case.dart';
import 'scheduling_date_view_controller.dart';

class SchedulingDateViewModel extends SchedulingDateProtocol {
  bool _step = true;
  bool _isLoading = false;

  String? _date;
  String? _period;
  String _groupValue = '';

  final SaveSchedulingUseCaseProtocol saveSchedulingUseCase;
  final Localization l10n;

  SchedulingDateViewModel({required this.l10n, required this.saveSchedulingUseCase});

  @override
  bool get isLoading => _isLoading;

  @override
  String? get period => _period;

  @override
  String? get date => _date;

  @override
  String get groupValue => _groupValue;

  @override
  bool get firstStep => _step;

  @override
  String get buttonLabel => l10n.continueLabel;

  @override
  bool get isDisabled {
    final date = _date?.isEmpty ?? true;
    final period = _period?.isEmpty ?? true;

    if (firstStep == true) return _groupValue.isEmpty;

    return date || period;
  }

  @override
  void didTapNextStep() {
    if (_groupValue == 'Sim') {
      final scheduling = SchedulingRequest(date: '', period: '', hasScheduling: true);
      _saveScheduling(scheduling: scheduling);
    } else {
      _step = false;

      notifyListeners();

      final date = _date?.isEmpty ?? true;
      final period = _period?.isEmpty ?? true;

      if (!date && !period) {
        final scheduling = SchedulingRequest(date: _date, period: _period, hasScheduling: false);

        _saveScheduling(scheduling: scheduling);
      }
    }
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

  @override
  bool selectBoolean(String radioValue) {
    return radioValue == groupValue;
  }

  @override
  void radioChange(String? value) {
    _groupValue = value ?? '';

    notifyListeners();
  }

  void _saveScheduling({required SchedulingRequest scheduling}) {
    _setLoading(true);

    saveSchedulingUseCase.execute(
      schedulingRequest: scheduling,
      success: () {
        _setLoading(false);
        goToSchedulingDone?.call();
      },
      failure: (_) {
        _setLoading(false);
      },
    );
  }
}
