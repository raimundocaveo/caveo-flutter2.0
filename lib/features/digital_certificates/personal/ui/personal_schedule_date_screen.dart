import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/svg_viewer.dart';
import '../../ui/digital_certificate_scaffold_content_widget.dart';
import '../../ui/digital_certificate_scaffold_top_bar_widget.dart';
import '../../ui/digital_certificate_scaffold_widget.dart';
import 'widgets/digital_certificate_personal_calendar.dart';
import 'widgets/digital_certificate_personal_scaffold_bottom_bar_widget.dart';
import 'widgets/digital_certificate_personal_scaffold_top_bar_widget.dart';
import 'widgets/digital_certificate_personal_scaffold_widget.dart';

class PersonalScheduleDateScreen extends StatefulWidget {
  const PersonalScheduleDateScreen({super.key});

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
          DigitalCertificatePersonalCalendar(
            selectedDate: null,
            onDateSelected: (date) {},
          ),
        ],
      ),
      bottomBar: DigitalCertificatePersonalScaffoldBottomBarWidget(
        child: ButtonWidget(
          text: 'Confirmar',
          onPressed: _handleConfirm,
        ),
      ),
    );

    // return Scaffold(
    //   backgroundColor: Tokens.colors.lightBackground.s100,
    //   extendBodyBehindAppBar: true,
    //   appBar: AppBar(
    //     backgroundColor: Tokens.colors.lightBackground.s100,
    //     surfaceTintColor: Tokens.colors.lightBackground.s100,
    //     automaticallyImplyLeading: false,
    //     elevation: 0,
    //     leading: IconButton(
    //       onPressed: _handleBack,
    //       icon: const Icon(Icons.close),
    //     ),
    //   ),
    //   body: SafeArea(
    //     child: Padding(
    //       padding: EdgeInsets.all(Tokens.spacing.s20),
    //       child: Column(
    //         crossAxisAlignment: CrossAxisAlignment.start,
    //         children: [
    //           const SvgViewer(
    //             width: 32,
    //             assetPath: Constants.icCaveoSmilePath,
    //           ),
    //           SizedBox(height: Tokens.spacing.s12),
    //           Text(
    //             'Escolha a data de agendamento',
    //             style: Tokens.typography.heading01Medium.copyWith(
    //               color: Tokens.colors.neutralDark.s500,
    //             ),
    //           ),
    //           SizedBox(height: Tokens.spacing.s12),
    //           Text(
    //             'A data de agendamento é a data que você vai emitir o certificado digital.',
    //             style: Tokens.typography.paragraph01Regular.copyWith(
    //               color: Tokens.colors.neutralDark.s500,
    //             ),
    //           ),
    //           SizedBox(height: Tokens.spacing.s12),
    //           DigitalCertificatePersonalCalendar(
    //             selectedDate: null,
    //             onDateSelected: (date) {},
    //           ),
    //         ],
    //       ),
    //     ),
    //   ),
    //   bottomNavigationBar: DigitalCertificatePersonalScaffoldBottomBarWidget(
    //     child: ButtonWidget(
    //       text: 'Confirmar',
    //       onPressed: _handleConfirm,
    //     ),
    //   ),
    // );
  }
}
