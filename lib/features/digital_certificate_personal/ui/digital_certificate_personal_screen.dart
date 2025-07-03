import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../design-system/elements/bottomsheets/fail_to_load_bottomsheet.dart';
import '../../../design-system/tokens.dart';
import '../../../support/extensions/widget_extension.dart';
import '../view_models/digital_certificate_personal_viewmodel.dart';
import 'digital_certificate_personal_options_screen.dart';
import 'widgets/digital_certificate_personal/digital_certificate_personal_bottom_bar.dart';
import 'widgets/digital_certificate_personal/digital_certificate_personal_content.dart';
import 'widgets/digital_certificate_personal/digital_certificate_personal_top_bar.dart';

class DigitalCertificatePersonalScreen extends StatefulWidget {
  const DigitalCertificatePersonalScreen({super.key});

  @override
  State<DigitalCertificatePersonalScreen> createState() => _DigitalCertificatePersonalScreenState();
}

class _DigitalCertificatePersonalScreenState extends State<DigitalCertificatePersonalScreen> {
  late final DigitalCertificatePersonalViewModel _viewModel;
  bool _listenerAttached = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _viewModel = context.read<DigitalCertificatePersonalViewModel>();
      if (!_listenerAttached) {
        _viewModel.loadCommand.addListener(_listenableLoad);
        _listenerAttached = true;
      }
      _viewModel.loadCommand.execute();
    });
  }

  @override
  void dispose() {
    if (_listenerAttached) {
      _viewModel.loadCommand.removeListener(_listenableLoad);
    }
    super.dispose();
  }

  Future<void> _listenableLoad() async {
    if (_viewModel.loadCommand.isFailure) {
      await showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        isDismissible: false,
        elevation: 0,
        builder: (_) => FailToLoadBottomsheetWidget(
          onTapTryAgain: _viewModel.loadCommand.execute,
        ),
      );
    }
  }

  Future<void> _handlePushOptionsScreen() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const DigitalCertificatePersonalOptionsScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<DigitalCertificatePersonalViewModel>();
    final mediaQuery = MediaQuery.of(context);

    return Scaffold(
      backgroundColor: Tokens.colors.lightBackground.s500,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Tokens.colors.darkBackground.s500,
        surfaceTintColor: Tokens.colors.darkBackground.s500,
        automaticallyImplyLeading: false,
        elevation: 0,
        toolbarHeight: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            const DigitalCertificatePersonalTopBar(),
            Expanded(
              child: Container(
                color: Tokens.colors.lightBackground.s100,
                child: RefreshIndicator(
                  onRefresh: viewModel.loadCommand.execute,
                  child: DigitalCertificatePersonalContent(
                    viewModel: viewModel,
                    mediaQuery: mediaQuery,
                    onOptionsPressed: _handlePushOptionsScreen,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: DigitalCertificatePersonalBottomBar(
        viewModel: viewModel,
      ).visibility(viewModel.isExpressTypeAvailable),
    );
  }
}

