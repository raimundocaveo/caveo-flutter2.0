import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../design-system/elements/bottomsheets/fail_to_load_bottomsheet.dart';
import '../../../design-system/tokens.dart';
import '../../../support/extensions/router_page_up_transition_extension.dart';
import '../ui/digital_certificate_scaffold_bottom_bar_widget.dart';
import '../ui/digital_certificate_scaffold_content_widget.dart';
import '../ui/digital_certificate_scaffold_top_bar_widget.dart';
import '../ui/digital_certificate_scaffold_widget.dart';
import '../ui/digital_certificate_scheduler_type_select_widget.dart';
import '../ui/forms/in_person_form_widget.dart';
import '../ui/forms/online_schedule_form.dart';
import '../data/models/digital_certificate_model.dart';
import '../view_models/base_digital_certificate_viewmodel.dart';

abstract class BaseDigitalCertificateScreen<
    T extends BaseDigitalCertificateViewModel> extends StatefulWidget {
  const BaseDigitalCertificateScreen({super.key});
}

abstract class BaseDigitalCertificateScreenState<
    T extends BaseDigitalCertificateViewModel,
    S extends BaseDigitalCertificateScreen<T>> extends State<S> {
  late T viewModel;

  String get screenTitle;
  String get screenDescription;
  Widget Function() get optionsScreenBuilder;
  Widget Function() get scheduledScreenBuilder;
  Widget Function(T viewModel) get bottomBarBuilder;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      viewModel = Provider.of<T>(context, listen: false);
      viewModel.loadCommand.addListener(_listenableLoad);
      viewModel.scheduleDigitalCertificateCommand
          .addListener(_listenableScheduleDigitalCertificate);
      viewModel.loadCommand.execute();
    });
  }

  @override
  void dispose() {
    viewModel.loadCommand.removeListener(_listenableLoad);
    viewModel.scheduleDigitalCertificateCommand
        .removeListener(_listenableScheduleDigitalCertificate);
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
        context.createPageUpTransition(scheduledScreenBuilder()),
      );
    }
  }

  Future<void> _handlePushOptionsScreen() async {
    await Navigator.of(context).push(
      context.createPageUpTransition(optionsScreenBuilder()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<T>();
    final mediaQuery = MediaQuery.of(context);
    final scheduleType = viewModel.digitalCertificateModel.scheduleType;

    final date = viewModel.digitalCertificateModel.date;
    final time = viewModel.digitalCertificateModel.time;

    final widgetMap = {
      DigitalCertificateScheduleType.inPerson: InPersonFormWidget(
        date: date,
        onDateConfirmed: (date) => viewModel.updateDate(date),
        time: time,
        onTimeConfirmed: (time) => viewModel.updateTime(time),
        place: viewModel.digitalCertificateModel.place?.address,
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
        title: screenTitle,
        description: screenDescription,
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
          builder: (context, value, child) => bottomBarBuilder(viewModel),
        ),
      ),
    );
  }
}
