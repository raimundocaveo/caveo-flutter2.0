import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../design-system/elements/fail_to_load_bottomsheet.dart';
import '../../../design-system/tokens.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/utils/app_routes.dart';
import '../../../support/utils/condition_navigation_pipe.dart';
import '../../banking/onboarding_banking/onboarding_banking_view.dart';
import '../../home/home_factory.dart';
import '../../permissions/ui/viewmodel/permissions_viewmodel.dart';
import '../../v2/onboarding/ui/onboarding_screen.dart';
import '../terms_viewmodel.dart';
import 'terms_bottombar.dart';
import 'terms_item.dart';
import 'terms_topbar.dart';

class TermsScreen extends StatefulWidget {
  final RouteSettings? desiredRoute;

  const TermsScreen({super.key, this.desiredRoute});

  @override
  State<TermsScreen> createState() => _TermsScreenState();
}

class _TermsScreenState extends State<TermsScreen> with WidgetsBindingObserver {
  late TermsViewModel _viewModel;
  late PermissionsViewModel _permissionsViewModel;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);
    _permissionsViewModel = context.read<PermissionsViewModel>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _viewModel = context.read<TermsViewModel>();
      _viewModel.loadCommand.addListener(_listenableLoad);
      _viewModel.loadCommand.execute();
      _viewModel.acceptTermsCommand.addListener(_listenableAcceptTerms);
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _viewModel.loadCommand.removeListener(_listenableLoad);
    _viewModel.acceptTermsCommand.removeListener(_listenableAcceptTerms);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _checkPermissions();
    }
  }

  Future<void> _checkPermissions() async {
    final locationResult = await _permissionsViewModel.getLocationPermission();
    final activityResult = await _permissionsViewModel.getActivityPermission();

    final hasLocation = locationResult;
    final hasActivity = activityResult;
    final allGranted =
        Platform.isIOS ? (hasLocation && hasActivity) : hasLocation;

    if (!mounted) return;
    final currentRouteName = ModalRoute.of(context)?.settings.name;
    if (currentRouteName == AppRoutes.permissions) return;
    if (!allGranted) {
      await Navigator.of(context).pushReplacementNamed(AppRoutes.permissions);
    }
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

  Future<void> _listenableAcceptTerms() async {
    if (_viewModel.acceptTermsCommand.isSuccess) {
      final desiredRoute = widget.desiredRoute;

      if (desiredRoute != null && desiredRoute.name != null) {
        await Navigator.of(context).pushReplacementNamed(
          desiredRoute.name!,
        );

        return;
      }

      await ConditionalNavigationPipe(
        context: context,
        steps: [
          NavigationStep(
            condition: _viewModel.hasFinishedOnboarding,
            fallbackPageBuilder: (ctx) => const OnboardingScreen(),
          ),
        ],
        lastStep: LastNavigationStep(
          condition: _viewModel.hasPendingBankingOnboarding,
          pageBuilder: (ctx) => const OnboardingBankingView(),
          fallbackPageBuilder: (ctx) => HomeFactory.home(context),
        ),
      ).start();

      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<TermsViewModel>();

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
            const TermsTopBar(),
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
                      Text(
                        'Para continuar, revise as atualizações dos nossos termos e condições abaixo e aceite para seguir aproveitando a experiência da Caveo.',
                        style: Tokens.typography.paragraph01Regular.copyWith(
                          color: Tokens.colors.neutralDark.s500,
                        ),
                      ),
                      SizedBox(height: Tokens.spacing.s20),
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

                          return _buildTermsList(viewModel);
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
      bottomNavigationBar: TermsBottomBar(viewModel: viewModel),
    );
  }

  Widget _buildTermsList(TermsViewModel viewModel) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: viewModel.terms.length,
      itemBuilder: (context, index) {
        return TermsItem(term: viewModel.terms[index]);
      },
      separatorBuilder: (context, index) {
        return SizedBox(height: Tokens.spacing.s16);
      },
    );
  }
}
