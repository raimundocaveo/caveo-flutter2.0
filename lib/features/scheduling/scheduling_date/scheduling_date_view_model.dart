import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../support/extensions/date_time_formatter.dart';
import '../../../support/extensions/general_extensions.dart';
import '../models/scheduling_request.dart';
import '../use_cases/save_scheduling_use_case.dart';
import 'scheduling_date_view_controller.dart';

class SchedulingDateViewModel extends SchedulingDateProtocol {
  bool _step = true;
  bool _isLoading = false;

  String? _date;
  String? _selectedPeriod;
  DateTime? _selectedDate;

  String _groupValue = '';
  final String _errorText = '';

  final SaveSchedulingUseCaseProtocol saveSchedulingUseCase;
  final Localization l10n;

  SchedulingDateViewModel({required this.l10n, required this.saveSchedulingUseCase});

  @override
  bool get isLoading => _isLoading;

  @override
  String? get period => _selectedPeriod;

  @override
  String? get date => _date;

  @override
  String get groupValue => _groupValue;

  @override
  bool get firstStep => _step;

  @override
  String get buttonLabel => l10n.continueLabel;

  @override
  String get errorText => _errorText;

  @override
  bool get isDisabled {
    final isDateEmpty = _selectedDate.isNull();
    final isPeriodEmpty = _selectedPeriod?.isEmpty ?? true;

    if (firstStep == true) return _groupValue.isEmpty;

    return isDateEmpty || isPeriodEmpty;
  }

  @override
  void didTapNextStep() {
    if (_groupValue == 'Sim') {
      final scheduling = SchedulingRequest(date: '', period: '', hasScheduling: true);
      _saveScheduling(scheduling: scheduling);
    } else {
      _step = false;

      notifyListeners();

      _verifyPeriod();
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
  void setDateOption(DateTime date) {
    _selectedDate = date;
    _date = date.toFormattedString(DateFormatType.shortDisplay);
    _selectedPeriod = null;

    notifyListeners();
  }

  @override
  void didTapPeriodPicker(String? value) {
    _selectedPeriod = value;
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

  void _verifyPeriod() {
    final date = _selectedDate;
    final period = _selectedPeriod;

    if (date == null || period == null) return;

    // if (_scheduledTomorrowAfterEndTime()) {
    //   _errorText = 'Agendamentos para o dia seguinte no período matutino não são mais permitidos';
    //   notifyListeners();
    //   return;
    // }

    final scheduling = SchedulingRequest(date: _date, period: _selectedPeriod, hasScheduling: false);

    _saveScheduling(scheduling: scheduling);
  }

  bool _scheduledTomorrowAfterEndTime() {
    final date = _selectedDate;

    if (date == null) return false;

    final now = DateTime.now().toUtc().subtract(const Duration(hours: 3));
    final tomorrow = now.add(const Duration(days: 1));

    final isTomorrow = date.isAtSameMomentAs(DateTime(tomorrow.year, tomorrow.month, tomorrow.day));
    final isAfterEndTime = now.hour >= 13;

    return isTomorrow && isAfterEndTime;
  }

  // bool _scheduledTomorrowAfterEndTime() {
  //   final date = _selectedDate;
  //   final period = _selectedPeriod;

  //   if (date == null || period == null) return false;

  //   final now = DateTime.now().toUtc().subtract(const Duration(hours: 3));
  //   final tomorrow = now.add(const Duration(days: 1));

  //   final isMorningPeriod = period == 'Matutino';

  //   return date.isAtSameMomentAs(tomorrow) && now.hour >= 13 && isMorningPeriod;
  // }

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

  @override
  List<String> get periodList {
    return [
      if (!_scheduledTomorrowAfterEndTime()) 'Matutino',
      'Vespertino',
    ];
  }
}
