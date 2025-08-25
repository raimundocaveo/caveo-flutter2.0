import 'package:flutter/material.dart';

import '../../data/models/digital_certificate_model.dart';
import '../../data/models/digital_certificate_schedule_option.dart';
import '../../ui/base_digital_certificate_options_screen.dart';
import '../../ui/schedule_type_radio/schedule_type_options_list_radio_widget.dart';
import '../view_models/legal_person_viewmodel.dart';

class LegalPersonOptionsScreen
    extends BaseDigitalCertificateOptionsScreen<LegalPersonViewModel> {
  const LegalPersonOptionsScreen({super.key});

  @override
  State<LegalPersonOptionsScreen> createState() =>
      _LegalPersonOptionsScreenState();
}

class _LegalPersonOptionsScreenState
    extends BaseDigitalCertificateOptionsScreenState<LegalPersonViewModel,
        LegalPersonOptionsScreen> {
  @override
  Widget buildOptionsWidget({
    required DigitalCertificateScheduleType selectedScheduleType,
    required int selectedIndex,
    required Function(DigitalCertificateScheduleType) onSelectionChanged,
    required List<DigitalCertificateScheduleOption> options,
  }) {
    return ScheduleTypeOptionsListRadioWidget(
      selectedScheduleType: selectedScheduleType,
      selectedIndex: selectedIndex,
      onSelectionChanged: onSelectionChanged,
      options: options,
    );
  }
}
