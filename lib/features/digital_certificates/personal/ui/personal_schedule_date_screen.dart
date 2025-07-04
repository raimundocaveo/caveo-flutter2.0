import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';
import '../../ui/digital_certificate_calendar_widget.dart';
import '../../ui/digital_certificate_scaffold_bottom_bar_widget.dart';
import '../../ui/digital_certificate_scaffold_content_widget.dart';
import '../../ui/digital_certificate_scaffold_top_bar_widget.dart';
import '../../ui/digital_certificate_scaffold_widget.dart';

class PersonalScheduleDateScreen extends StatefulWidget {
  const PersonalScheduleDateScreen({
    super.key,
  });

  @override
  State<PersonalScheduleDateScreen> createState() => _PersonalScheduleDateScreenState();
}

class _PersonalScheduleDateScreenState extends State<PersonalScheduleDateScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _handleConfirm() {
    Navigator.pop(context, true);
  }

  void _handleBack() {
    Navigator.pop(context, false);
  }

  @override
  Widget build(BuildContext context) {
    return DigitalCertificateScaffoldWidget(
      onRefresh: () async {},
      appBarBackgroundColor: Tokens.colors.lightBackground.s100,
      topBar: DigitalCertificateScaffoldTopBarWidget.defaultStyle(
        title: 'Escolha a data de agendamento',
        description: 'A data de agendamento é a data que você vai emitir o certificado digital.',
        icon: Icons.close,
        onBackPressed: _handleBack,
      ),
      content: DigitalCertificateScaffoldContentWidget(
        mediaQuery: MediaQuery.of(context),
        children: [
          DigitalCertificateCalendarWidget(
            selectedDate: null,
            onDateSelected: (date) {},
          ),
        ],
      ),
      bottomBar: DigitalCertificateScaffoldBottomBarWidget(
        child: ButtonWidget(
          text: 'Confirmar',
          onPressed: _handleConfirm,
        ),
      ),
    );
  }
}
