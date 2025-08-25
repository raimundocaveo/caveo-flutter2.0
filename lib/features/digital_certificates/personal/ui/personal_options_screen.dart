import 'package:flutter/material.dart';

import '../../data/models/digital_certificate_model.dart';
import '../../data/models/digital_certificate_schedule_option.dart';
import '../../ui/base_digital_certificate_options_screen.dart';
import '../../ui/schedule_type_radio/schedule_type_options_list_radio_widget.dart';
import '../view_models/personal_viewmodel.dart';

class PersonalOptionsScreen
    extends BaseDigitalCertificateOptionsScreen<PersonalViewModel> {
  const PersonalOptionsScreen({super.key});

  @override
  State<PersonalOptionsScreen> createState() => _PersonalOptionsScreenState();
}

class _PersonalOptionsScreenState
    extends BaseDigitalCertificateOptionsScreenState<PersonalViewModel,
        PersonalOptionsScreen> {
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
