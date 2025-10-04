import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:result_command/result_command.dart';

import '../../../design-system/ui/button.dart';
import '../../../design-system/ui/text_input/underline_text_input.dart';
import '../../../support/extensions/string_validations.dart';
import '../services/auth_provider.dart';
import '../services/auth_provider_cognito.dart';
import '../view_models/forgot_password_viewmodel.dart';
import 'auth_page_scaffold.dart';
import 'auth_page_title.dart';
import 'bottomsheets/code_mismatch_bottomsheet.dart';
import 'bottomsheets/expired_code_bottomsheet.dart';
import 'bottomsheets/limit_exceeded_bottomsheet.dart';

class ForgotPasswordScreen extends StatefulWidget {
  final String? email;
  const ForgotPasswordScreen({
    Key? key,
    required this.email,
  }) : super(key: key);

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPasswordScreen> {
  late TextEditingController _controller;
  final FocusNode focusNode = FocusNode();
  final FocusScopeNode _focusScopeNode = FocusScopeNode();
  late ForgotPasswordViewModel viewModel;
  final ValueNotifier<String?> forgotError = ValueNotifier<String?>(null);

  @override
  void initState() {
    super.initState();
    focusNode.requestFocus();
    _focusScopeNode.requestFocus(focusNode);
    _controller = TextEditingController();
    viewModel = Provider.of<ForgotPasswordViewModel>(context, listen: false);

    viewModel.email = widget.email ?? '';
    _controller.text = widget.email ?? '';

    viewModel.forgotPasswordCommand.addListener(_listenable);
    viewModel.forgotPasswordCommand.reset();
  }

  Future<void> _listenable() async {
    final viewModel =
        Provider.of<ForgotPasswordViewModel>(context, listen: false);

    if (viewModel.forgotPasswordCommand.isSuccess) {
      final response = viewModel.resetPasswordResponse;

      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (!mounted) return;
        viewModel.forgotPasswordCommand.reset();
        forgotError.value = null;

        if (response == ResetPasswordResponse.changePassword) {
          await Navigator.pushReplacementNamed(
            context,
            '/temporary-password/success',
            arguments: {
              'email': viewModel.email,
            },
          );
          return;
        }

        if (response == ResetPasswordResponse.confirmForgotPassword) {
          await Navigator.pushReplacementNamed(
            context,
            '/reset-password/success',
            arguments: {
              'email': viewModel.email,
            },
          );
          return;
        }

        await Navigator.pushReplacementNamed(
          context,
          '/reset-password/success',
          arguments: {
            'email': viewModel.email,
          },
        );
      });
    }

    if (viewModel.forgotPasswordCommand.isFailure) {
      final response = viewModel.forgotPasswordCommand.value as FailureCommand;

      debugPrint('response of forgot password ${response.error}');

      if (response.error is NotAuthorizedException) {
        // here we explain to user to login with the password that was sent to the email
        await Navigator.pushReplacementNamed(
          context,
          '/temporary-password/success',
          arguments: {
            'email': viewModel.email,
          },
        );
      } else if (response.error is LimitExceededException) {
        await showLimitExceededModal(
          context,
        );
      } else {
        forgotError.value = 'Ocorreu um erro ao enviar o e-mail';
      }
    }
  }

  @override
  void dispose() {
    viewModel.forgotPasswordCommand.removeListener(_listenable);
    _controller.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ForgotPasswordViewModel>();

    return AuthPageScaffold(
      body: Column(
        children: [
          const AuthPageTitle(
            title: 'Esqueci minha senha',
            description:
                'Vamos enviar um e-mail com orientações para você redefinir sua senha',
          ),
          ValueListenableBuilder(
            valueListenable: forgotError,
            builder: (context, value, child) {
              return UnderlineTextInput(
                onChanged: (email) => setState(() {
                  viewModel.email = email;
                  forgotError.value = null;
                }),
                errorText: forgotError.value,
                error: forgotError.value != null,
                controller: _controller,
              );
            },
          ),
        ],
      ),
      footer: ListenableBuilder(
          listenable: viewModel.forgotPasswordCommand,
          builder: (context, snapshot) {
            return ButtonWidget(
              isDisabled: viewModel.email.isEmail == false ||
                  viewModel.forgotPasswordCommand.isRunning,
              isLoading: viewModel.forgotPasswordCommand.isRunning,
              variant: ButtonVariant.success,
              onPressed: () =>
                  viewModel.forgotPasswordCommand.execute(viewModel.email),
              text: 'Enviar instruções',
            );
          }),
    );
  }
}

class InstructionModalTrigger extends StatelessWidget {
  const InstructionModalTrigger({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ForgotPasswordViewModel>(
      builder: (context, viewModel, child) {
        if (!viewModel.isShowSuccessModal) return const SizedBox.shrink();

        Future.microtask(() {
          showInstructionModal(context);
          viewModel.closeModal();
        });

        return const SizedBox.shrink();
      },
    );
  }
}

void showInstructionModal(BuildContext context) {
  showModalBottomSheet(
    barrierColor: Colors.white,
    useSafeArea: true,
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    builder: (context) => const InstructionModalContent(),
  );
}

Future<void> showLimitExceededModal(BuildContext context) async {
  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    elevation: 0,
    builder: (_) {
      return const LimitExceededBottomsheetWidget();
    },
  );
}

Future<void> showExpiredCodeModal(BuildContext context) async {
  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    elevation: 0,
    builder: (_) {
      return const ExpiredCodeBottomsheetWidget();
    },
  );
}

Future<void> showCodeMismatchModal(BuildContext context) async {
  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    elevation: 0,
    builder: (_) {
      return const CodeMismatchBottomsheetWidget();
    },
  );
}

class InstructionModalContent extends StatelessWidget {
  const InstructionModalContent({super.key});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 1.0,
      minChildSize: 0.5,
      expand: true,
      builder: (context, scrollController) {
        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
          body: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: ListView(
                      controller: scrollController,
                      padding: const EdgeInsets.all(24),
                      children: const [
                        Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'E-mail enviado!',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: 16),
                              Text(
                                'Foi enviado um e-mail com instruções para você redefinir sua senha.',
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Fechar"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
