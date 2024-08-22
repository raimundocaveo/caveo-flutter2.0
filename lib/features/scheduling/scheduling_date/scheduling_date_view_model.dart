import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../shared/utils/datetime_util.dart';
import '../../../support/extensions/date_time_formatter.dart';
import '../../../support/extensions/general_extensions.dart';
import '../models/scheduling_request.dart';
import '../use_cases/save_scheduling_use_case.dart';
import 'scheduling_date_view_controller.dart';

class SchedulingDateViewModel extends SchedulingDateProtocol {
  bool _step = false;
  bool _isLoading = false;

  String? _date;
  String? _selectedPeriod;
  DateTime? _selectedDate;

  String _groupValue = '';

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
  bool get isDisabled {
    final isDateEmpty = _selectedDate.isNull();
    final isPeriodEmpty = _selectedPeriod?.isEmpty ?? true;

    if (firstStep == true) return _groupValue.isEmpty;

    return isDateEmpty || isPeriodEmpty;
  }

  @override
  List<String> get periodList {
    final isTomorrowAfterEndTime = _selectedDate?.isTomorrowAfterEndTime(endTime: 16) ?? false;
    final isMondaySelectedFromWeekend = _selectedDate?.isMondaySelectedFromWeekend() ?? false;

    final isMorningAllowed = !isTomorrowAfterEndTime && !isMondaySelectedFromWeekend;

    return [
      if (isMorningAllowed) l10n.schedulingDateMorningLabel,
      l10n.schedulingDateAfternoonLabel,
    ];
  }

  @override
  void didTapPreviousFormStep() {
    onTapPreviousFormStep?.call();
  }

  @override
  void didTapDatePicker() {
    onTapDatePicker?.call();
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

  void _verifyPeriod() {
    final date = _selectedDate;
    final period = _selectedPeriod;

    if (date == null || period == null) return;

    final scheduling = SchedulingRequest(date: _date, period: _selectedPeriod, hasScheduling: false);

    _saveScheduling(scheduling: scheduling);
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

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}
