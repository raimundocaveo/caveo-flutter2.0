import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../design-system/elements/bottomsheets/fail_to_load_bottomsheet.dart';
import '../../../../design-system/tokens.dart';
import '../../../../support/extensions/router_page_up_transition_extension.dart';
import '../../ui/digital_certificate_scaffold_bottom_bar_widget.dart';
import '../../ui/digital_certificate_scaffold_content_widget.dart';
import '../../ui/digital_certificate_scaffold_top_bar_widget.dart';
import '../../ui/digital_certificate_scaffold_widget.dart';
import '../../ui/digital_certificate_scheduler_type_select_widget.dart';
import '../../ui/forms/in_person_form_widget.dart';
import '../../ui/forms/online_schedule_form.dart';
import '../domain/models/digital_certificate_personal_model.dart';
import '../view_models/personal_viewmodel.dart';
import 'personal_options_screen.dart';
import 'personal_scheduled_screen.dart';
import 'widgets/personal_bottom_bar_widget.dart';

class PersonalScreen extends StatefulWidget {
  const PersonalScreen({super.key});

  @override
  State<PersonalScreen> createState() => _PersonalScreenState();
}

class _PersonalScreenState extends State<PersonalScreen> {
  late PersonalViewModel viewModel;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      viewModel = Provider.of<PersonalViewModel>(context, listen: false);
      viewModel.loadCommand.addListener(_listenableLoad);
      viewModel.scheduleDigitalCertificateCommand.addListener(_listenableScheduleDigitalCertificate);
      viewModel.loadCommand.execute();
    });
  }

  @override
  void dispose() {
    viewModel.loadCommand.removeListener(_listenableLoad);
    viewModel.scheduleDigitalCertificateCommand.removeListener(_listenableScheduleDigitalCertificate);
    super.dispose();
  }

  Future<void> _listenableLoad() async {
    if (viewModel.loadCommand.isFailure) {
      await showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        isDismissible: false,
        elevation: 0,
        builder: (_) => FailToLoadBottomsheetWidget(
          onTapTryAgain: viewModel.loadCommand.execute,
        ),
      );
    }
  }

  Future<void> _listenableScheduleDigitalCertificate() async {
    if (viewModel.scheduleDigitalCertificateCommand.isFailure) {
      await showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        isDismissible: false,
        elevation: 0,
        builder: (_) => FailToLoadBottomsheetWidget(
          onTapTryAgain: viewModel.scheduleDigitalCertificateCommand.execute,
        ),
      );
      return;
    }

    if (viewModel.scheduleDigitalCertificateCommand.isSuccess) {
      await Navigator.of(context).push(
        context.createPageUpTransition(
          const PersonalScheduledScreen(),
        ),
      );
    }
  }

  Future<void> _handlePushOptionsScreen() async {
    await Navigator.of(context).push(
      context.createPageUpTransition(
        const PersonalOptionsScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PersonalViewModel>();
    final mediaQuery = MediaQuery.of(context);
    final scheduleType = viewModel.personalModel.scheduleType;

    final date = viewModel.personalModel.date;
    final time = viewModel.personalModel.time;

    final widgetMap = {
      DigitalCertificateScheduleType.inPerson: InPersonFormWidget(
        date: date,
        onDateConfirmed: (date) => viewModel.updateDate(date),
        time: time,
        onTimeConfirmed: (time) => viewModel.updateTime(time),
        place: viewModel.personalModel.place?.address,
      ),
      DigitalCertificateScheduleType.onlineSchedule: OnlineScheduleFormWidget(
        date: date,
        onDateConfirmed: (date) => viewModel.updateDate(date),
        time: time,
        onTimeConfirmed: (time) => viewModel.updateTime(time),
      ),
    };

    return DigitalCertificateScaffoldWidget(
      onRefresh: viewModel.loadCommand.execute,
      topBar: DigitalCertificateScaffoldTopBarWidget.gradient(
        title: 'Agendamento do certificado digital Pessoa Física',
        description: 'O certificado digital de pessoa física (e-CPF) é como uma identidade digital. Ele é necessário para abrir sua empresa.',
        icon: Icons.arrow_back,
        onBackPressed: () => Navigator.pop(context),
      ),
      content: DigitalCertificateScaffoldContentWidget(
        contentPaddings: EdgeInsets.symmetric(
          horizontal: Tokens.spacing.s20,
          vertical: Tokens.spacing.s32,
        ),
        mediaQuery: mediaQuery,
        children: [
          Text(
            'Forma de agendamento',
            style: Tokens.typography.heading02Medium.copyWith(
              color: Tokens.colors.neutralDark.s700, 
            ),
          ),
          SizedBox(height: Tokens.spacing.s12),
          DigitalCertificateSchedulerTypeSelectWidget(
            selectedType: scheduleType,
            onPressed: _handlePushOptionsScreen,
          ),
          SizedBox(height: Tokens.spacing.s20),
          widgetMap[scheduleType] ?? const SizedBox.shrink(),
        ],
      ),
      bottomBar: DigitalCertificateScaffoldBottomBarWidget(
        child: ValueListenableBuilder(
          valueListenable: viewModel.scheduleDigitalCertificateCommand,
          builder: (context, value, child) => PersonalBottomBarWidget(viewModel: viewModel),
        ),
      ),
    );
  }
}
