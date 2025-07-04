import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';
import '../../ui/digital_certificate_scaffold_content_widget.dart';
import '../view_models/personal_viewmodel.dart';
import 'screens/digital_certificate_personal_scheduled/widgets/digital_certificate_scheduled_content_widget.dart';
import 'screens/digital_certificate_personal_scheduled/widgets/digital_certificate_scheduled_item.dart';
import 'widgets/digital_certificate_personal_scaffold_bottom_bar_widget.dart';
import 'widgets/digital_certificate_personal_scaffold_top_bar_widget.dart';
import 'widgets/digital_certificate_personal_scaffold_widget.dart';

class PersonalScheduledScreen extends StatefulWidget {
  const PersonalScheduledScreen({super.key});

  @override
  State<PersonalScheduledScreen> createState() => _PersonalScheduledScreenState();
}

class _PersonalScheduledScreenState extends State<PersonalScheduledScreen> {
  late PersonalViewModel viewModel;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      viewModel = Provider.of<PersonalViewModel>(context, listen: false);
    });
    
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);

    return DigitalCertificatePersonalScaffoldWidget(
      onRefresh: () async {},
      topBar: DigitalCertificatePersonalScaffoldTopBarWidget(
        title: 'Certificado digital agendado com sucesso!',
        iconPath: Icons.close,
        onBackPressed: () => Navigator.pop(context),
      ),
      content: DigitalCertificateScaffoldContentWidget(
        mediaQuery: mediaQuery,
        contentPaddings: EdgeInsets.symmetric(
          horizontal: Tokens.spacing.s20,
          vertical: Tokens.spacing.s32,
        ),
        children: [
          Text(
            'Seu certificado digital pessoa física foi agendado com sucesso. Confira abaixo as informações.',
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.neutralDark.s500,
            ),
          ),
          SizedBox(height: Tokens.spacing.s20),
          const DigitalCertificateScheduledItem(
            titleText: 'Forma de agendamento',
            descriptionText: 'Videconferencia Online',
          ),
          SizedBox(height: Tokens.spacing.s16),
          const DigitalCertificateScheduledItem(
            titleText: 'Data e horário do agendamento',
            descriptionText: '10/05/2025 às 15:30',
          ),
          SizedBox(height: Tokens.spacing.s16),
          const DigitalCertificateScheduledItem(
            titleText: 'Local do atendimento',
            descriptionText: 'R. Funchal, 263 - Vila Olímpia, São Paulo - SP, 04551-060',
          ),
        ],
      ),
      bottomBar: DigitalCertificatePersonalScaffoldBottomBarWidget(
        child: ButtonWidget(
          text: 'Reagendar certificado digital',
          onPressed: () {},
        ),
      ),
    );


    // return Scaffold(
    //   backgroundColor: Tokens.colors.lightBackground.s500,
    //   extendBodyBehindAppBar: true,
    //   appBar: AppBar(
    //     backgroundColor: Tokens.colors.darkBackground.s500,
    //     surfaceTintColor: Tokens.colors.darkBackground.s500,
    //     automaticallyImplyLeading: false,
    //     elevation: 0,
    //     toolbarHeight: 0,
    //   ),
    //   body: SafeArea(
    //     child: Column(
    //       children: [
    //         const DigitalCertificateScheduledTopBar(),
    //         Expanded(
    //           child: Container(
    //             padding: EdgeInsets.symmetric(
    //               horizontal: Tokens.spacing.s20,
    //               vertical: Tokens.spacing.s32,
    //             ),
    //             color: Tokens.colors.lightBackground.s100,
    //             child: RefreshIndicator(
    //               onRefresh: () async {},
    //               child: Column(
    //                 crossAxisAlignment: CrossAxisAlignment.start,
    //                 children: [
    //                   Text(
    //                     'Seu certificado digital pessoa física foi agendado com sucesso. Confira abaixo as informações.',
    //                     style: Tokens.typography.paragraph01Regular.copyWith(
    //                       color: Tokens.colors.neutralDark.s500,
    //                     ),
    //                   ),
    //                   SizedBox(height: Tokens.spacing.s20),
    //                   const DigitalCertificateScheduledItem(
    //                     titleText: 'Forma de agendamento',
    //                     descriptionText: 'Videconferencia Online',
    //                   ),
    //                   SizedBox(height: Tokens.spacing.s16),
    //                   const DigitalCertificateScheduledItem(
    //                     titleText: 'Data e horário do agendamento',
    //                     descriptionText: '10/05/2025 às 15:30',
    //                   ),
    //                   SizedBox(height: Tokens.spacing.s16),
    //                   const DigitalCertificateScheduledItem(
    //                     titleText: 'Local do atendimento',
    //                     descriptionText: 'R. Funchal, 263 - Vila Olímpia, São Paulo - SP, 04551-060',
    //                   ),
    //                 ],
    //               ),
    //             ),
    //           ),
    //         ),
    //       ],
    //     ),
    //   ),
    //   bottomNavigationBar: const DigitalCertificateScheduledBottomBarWidget(),
    // );
  }
}
