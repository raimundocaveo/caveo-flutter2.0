import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../design-system/elements/bottomsheets/fail_to_load_bottomsheet.dart';
import '../../../design-system/tokens.dart';
import '../../../design-system/ui/button.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../domain/models/digital_certificate_personal_model.dart';
import '../view_models/digital_certificate_personal_viewmodel.dart';
import 'digital_certificate_personal_options_screen.dart';
import 'widgets/digital_certificate_personal/digital_certificate_personal_bottom_bar.dart';
import 'widgets/digital_certificate_personal/digital_certificate_personal_top_bar.dart';

class DigitalCertificatePersonalScreen extends StatefulWidget {
  const DigitalCertificatePersonalScreen({super.key});

  @override
  State<DigitalCertificatePersonalScreen> createState() => _DigitalCertificatePersonalScreenState();
}

class _DigitalCertificatePersonalScreenState extends State<DigitalCertificatePersonalScreen> {
  late DigitalCertificatePersonalViewModel _viewModel;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _viewModel = context.read<DigitalCertificatePersonalViewModel>();
      _viewModel.loadCommand.addListener(_listenableLoad);
      _viewModel.loadCommand.execute();
    });
  }

  @override
  void dispose() {
    _viewModel.loadCommand.removeListener(_listenableLoad);
    super.dispose();
  }

  Future<void> _listenableLoad() async {
    if (_viewModel.loadCommand.isFailure) {
      await showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        isDismissible: false,
        elevation: 0,
        builder: (_) {
          return FailToLoadBottomsheetWidget(
            onTapTryAgain: _viewModel.loadCommand.execute,
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<DigitalCertificatePersonalViewModel>();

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
                padding: EdgeInsets.symmetric(
                  horizontal: Tokens.spacing.s20,
                  vertical: Tokens.spacing.s32,
                ),
                decoration: BoxDecoration(
                  color: Tokens.colors.neutralLight.s500,
                ),
                child: RefreshIndicator(
                  onRefresh: viewModel.loadCommand.execute,
                  child: ListView(
                    children: [
                      ValueListenableBuilder(
                        valueListenable: viewModel.loadCommand,
                        builder: (context, _, __) {
                          final mediaQuery = MediaQuery.of(context);

                          if (viewModel.loadCommand.isRunning) {
                            return SizedBox(
                              height: mediaQuery.size.height * 0.5,
                              child: const Center(
                                child: LoadingPlaceholder(),
                              ),
                            );
                          }

                          return Column(
                            children: [
                              Text(
                                'A ${viewModel.digitalCertificatePersonalModel.scheduleType.translated}',
                                style: Tokens.typography.paragraph01Regular.copyWith(
                                  color: Tokens.colors.neutralDark.s500,
                                ),
                              ),
                              SizedBox(height: Tokens.spacing.s12),
                              ButtonWidget(
                                text: 'Entrar na fila',
                                onPressed: () async {
                                  await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const DigitalCertificatePersonalOptionsScreen(),
                                    ),
                                  );
                                },
                              ),
                            ],
                          );
                        },
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: DigitalCertificatePersonalBottomBar(
        viewModel: viewModel,
      ),
    );
  }
}
