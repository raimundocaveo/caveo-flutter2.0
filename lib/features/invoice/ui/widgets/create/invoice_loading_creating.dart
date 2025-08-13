import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:result_command/result_command.dart';

import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../support/utils/app_routes.dart';

enum InvoiceLoadingState { loading, error, success }

class InvoiceLoadingCreating extends StatefulWidget {
  final Listenable listenable;
  final Command command;

  const InvoiceLoadingCreating({
    super.key,
    required this.listenable,
    required this.command,
  });

  @override
  State<InvoiceLoadingCreating> createState() => _InvoiceLoadingCreatingState();
}

class _InvoiceLoadingCreatingState extends State<InvoiceLoadingCreating> {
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
      Future.delayed(const Duration(seconds: 4), () {
        if (!mounted) return;
        Navigator.of(context).popUntil(
          (route) => route.settings.name == AppRoutes.invoice,
        );
      });
    }
  }

  InvoiceLoadingState get loadingState {
    if (widget.command.isRunning) {
      return InvoiceLoadingState.loading;
    } else if (widget.command.isFailure) {
      showError.value = true;
      return InvoiceLoadingState.error;
    } else if (widget.command.isSuccess) {
      return InvoiceLoadingState.success;
    }
    return InvoiceLoadingState.loading;
  }

  String get path {
    switch (loadingState) {
      case InvoiceLoadingState.loading:
        return 'assets/animated_loading.json';
      case InvoiceLoadingState.error:
        return 'assets/animated_loading_error.json';
      case InvoiceLoadingState.success:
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
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: Lottie.asset(
                      path,
                      key: ValueKey(path),
                      width: 200,
                      height: 200,
                      fit: BoxFit.fill,
                      repeat: loadingState == InvoiceLoadingState.loading,
                    ),
                  ),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: loadingState == InvoiceLoadingState.error
                        ? _ErrorState()
                        : const SizedBox.shrink(),
                  ),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: loadingState == InvoiceLoadingState.success
                        ? _SuccessState()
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
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Nota fiscal emitida com sucesso!',
          style: Tokens.typography.heading01Bold
              .copyWith(color: Tokens.colors.neutralDark.s600),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: Tokens.spacing.s12),
        Text(
          'Sua solicitação de emissão de nota fiscal foi feita com sucesso.',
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
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Erro na emissão',
          style: Tokens.typography.heading01Bold
              .copyWith(color: Tokens.colors.neutralDark.s600),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: Tokens.spacing.s12),
        Text(
          'Não conseguimos fazer a emissão da nota fiscal, entre em contato com atendimento para resolvermos.',
          style: Tokens.typography.paragraph01Regular.copyWith(
            color: Tokens.colors.neutralDark.s600,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: Tokens.spacing.s20),
        ButtonWidget(text: 'Falar com o atendmento', onPressed: () {}),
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
