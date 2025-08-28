import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:result_command/result_command.dart';
import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../v2/onboarding/view_models/help_button_viewmodel.dart';

enum LoadingState { loading, error, success }

class LoadingScreen extends StatefulWidget {
  final Listenable listenable;
  final Command command;
  final VoidCallback onCallback;
  final String onSuccessTitle;
  final String onSuccessDescription;
  final String onErrorTitle;
  final String onErrorDescription;

  const LoadingScreen({
    super.key,
    required this.listenable,
    required this.command,
    required this.onCallback,
    required this.onSuccessTitle,
    required this.onSuccessDescription,
    required this.onErrorTitle,
    required this.onErrorDescription,
  });

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  final showError = ValueNotifier<bool>(false);
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    widget.listenable.addListener(_onStateChanged);
  }

  @override
  void dispose() {
    widget.listenable.removeListener(_onStateChanged);
    super.dispose();
  }

  void _onStateChanged() {
    if (widget.command.isSuccess && !_navigated && mounted) {
      _navigated = true;
      Future.delayed(
        const Duration(seconds: 2),
        () {
          if (!mounted) return;
          widget.onCallback();
        },
      );
    }
  }

  LoadingState get loadingState {
    if (widget.command.isRunning) {
      return LoadingState.loading;
    } else if (widget.command.isFailure) {
      showError.value = true;
      return LoadingState.error;
    } else if (widget.command.isSuccess) {
      return LoadingState.success;
    }
    return LoadingState.loading;
  }

  String get path {
    switch (loadingState) {
      case LoadingState.loading:
        return 'assets/animated_loading.json';
      case LoadingState.error:
        return 'assets/animated_loading_error.json';
      case LoadingState.success:
        return 'assets/animated_loading_success.json';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AnimatedBuilder(
          animation: widget.listenable,
          builder: (_, __) {
            return Padding(
              padding: EdgeInsets.all(Tokens.spacing.s20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimatedBuilder(
                    animation: widget.listenable,
                    builder: (context, snapshot) {
                      return AppBar(
                        leading: IconButton(
                          icon: Icon(
                            loadingState == LoadingState.error
                                ? Icons.close
                                : null,
                            color: Colors.white,
                          ),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                        ),
                      );
                    },
                  ),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: Lottie.asset(
                      path,
                      key: ValueKey(path),
                      width: 200,
                      height: 200,
                      fit: BoxFit.fill,
                      repeat: loadingState == LoadingState.loading,
                    ),
                  ),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: loadingState == LoadingState.error
                        ? _ErrorState(
                            title: widget.onErrorTitle,
                            description: widget.onErrorDescription,
                          )
                        : const SizedBox.shrink(),
                  ),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: loadingState == LoadingState.success
                        ? _SuccessState(
                            title: widget.onSuccessTitle,
                            description: widget.onSuccessDescription,
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _SuccessState extends StatelessWidget {
  final String title;
  final String description;
  const _SuccessState({
    required this.title,
    required this.description,
  });
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          title,
          style: Tokens.typography.heading01Bold
              .copyWith(color: Tokens.colors.neutralDark.s600),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: Tokens.spacing.s12),
        Text(
          description,
          style: Tokens.typography.paragraph01Regular.copyWith(
            color: Tokens.colors.neutralDark.s600,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String title;
  final String description;
  const _ErrorState({
    required this.title,
    required this.description,
  });
  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<HelpButtonViewModel>();

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          title,
          style: Tokens.typography.heading01Bold
              .copyWith(color: Tokens.colors.neutralDark.s600),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: Tokens.spacing.s12),
        Text(
          description,
          style: Tokens.typography.paragraph01Regular.copyWith(
            color: Tokens.colors.neutralDark.s600,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: Tokens.spacing.s20),
        AnimatedBuilder(
          animation: viewModel.helpCommand,
          builder: (context, snapshot) {
            return ButtonWidget(
              isLoading: viewModel.helpCommand.isRunning,
              isDisabled: viewModel.helpCommand.isRunning,
              text: 'Falar com o atendimento',
              onPressed: viewModel.helpCommand.execute,
            );
          },
        ),
        SizedBox(height: Tokens.spacing.s12),
        ButtonWidget(
          isFill: false,
          text: 'Tentar novamente',
          onPressed: () {
            Navigator.of(context).pop();
          },
        )
      ],
    );
  }
}
