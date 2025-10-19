import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../design-system/tokens.dart';
import '../../../design-system/ui/button.dart' as buttonwidget;
import '../../../design-system/ui/text_input/underline_text_input.dart';
import '../../../shared/services/rum/rum_metrics_service.dart';
import '../view_models/login_viewmodel.dart';
import 'auth_page_title.dart';

class EmailScreen extends StatefulWidget {
  const EmailScreen({super.key});

  @override
  State<EmailScreen> createState() => _EmailScreenState();
}

class _EmailScreenState extends State<EmailScreen> {
  final FocusNode _focusNode = FocusNode();
  late final DateTime _screenStartTime;
  late final Stopwatch _screenStopwatch;

  @override
  void initState() {
    super.initState();
    _screenStartTime = DateTime.now();
    _screenStopwatch = Stopwatch()..start();
    _focusNode.requestFocus();

    // Track screen performance
    RUMMetricsService.trackScreenPerformance(
      screenName: 'email_screen',
      loadTime: Duration.zero, // Will be updated in build
      renderTime: Duration.zero, // Will be updated in build
    );
  }

  @override
  void dispose() {
    super.dispose();
    _focusNode.unfocus();
    _focusNode.dispose();

    // Track user journey when leaving screen
    final timeOnScreen = _screenStopwatch.elapsed;
    RUMMetricsService.trackUserJourney(
      journeyStep: 'email_input_completed',
      screen: 'email_screen',
      timeOnScreen: timeOnScreen,
      additionalData: {
        'screen_duration_ms': timeOnScreen.inMilliseconds,
        'screen_exit_time': DateTime.now().toIso8601String(),
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<LoginViewModel>();

    // Track screen render performance
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final renderTime = _screenStopwatch.elapsed;
      RUMMetricsService.trackScreenPerformance(
        screenName: 'email_screen',
        loadTime: DateTime.now().difference(_screenStartTime),
        renderTime: renderTime,
        additionalData: {
          'widget_count': 1, // Basic widget count
          'has_email_providers': viewModel.emailProviders.isNotEmpty,
        },
      );
    });

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pushReplacementNamed(context, '/welcome'),
        ),
      ),
      resizeToAvoidBottomInset: true,
      floatingActionButton: IconButton.filled(
        highlightColor: Tokens.colors.brand.s700,
        focusColor: Tokens.colors.brand.s700,
        hoverColor: Tokens.colors.brand.s700,
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.resolveWith((states) {
            if (states.contains(MaterialState.disabled)) {
              return Tokens.colors.neutral.s400;
            }
            return Tokens.colors.brand.s700;
          }),
        ),
        icon: const Icon(Icons.arrow_forward, size: 20, color: Colors.white),
        onPressed: _validateEmail(viewModel, context),
      ),
      body: SafeArea(
        minimum: const EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          reverse: true,
          child: Column(
            children: [
              const AuthPageTitle(
                title: 'Digite seu e-mail',
                description:
                    'Informe seu e-mail abaixo para que a gente possa prosseguir com o cadastro ou acesso à conta.',
              ),
              const SizedBox(height: 24),
              UnderlineTextInput(
                hintText: 'seu-endereco@email.com',
                controller: viewModel.emailController,
                keyboardType: TextInputType.emailAddress,
                onChanged: viewModel.setEmail,
                rightIcon: viewModel.emailController.text.isNotEmpty
                    ? const Icon(Icons.close, size: 20)
                    : null,
                autocorrect: false,
                onTapIcon: () {
                  viewModel.emailController.clear();
                  viewModel.setEmail('');
                },
                validator: viewModel.credentialsValidation
                    .byField(viewModel.credentials, 'email'),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: AnimatedOpacity(
                  opacity: viewModel.isEmailProviderVisible ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 300),
                  child: SizedBox(
                    height: 40,
                    child: ListView(
                      padding: const EdgeInsets.only(left: 16),
                      scrollDirection: Axis.horizontal,
                      physics: const ClampingScrollPhysics(),
                      shrinkWrap: true,
                      children: [
                        for (final provider in viewModel.emailProviders)
                          GestureDetector(
                            behavior: HitTestBehavior.translucent,
                            child: Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ConstrainedBox(
                                constraints:
                                    const BoxConstraints(maxWidth: 200),
                                child: EmailProviderButton(
                                  label: provider,
                                  onPressed: () {
                                    viewModel.setEmailProvider(provider);
                                  },
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Function()? _validateEmail(LoginViewModel viewModel, BuildContext context) {
    final isEmailValid = viewModel.credentialsValidation
            .byField(viewModel.credentials, 'email')() ==
        null;

    return isEmailValid
        ? () {
            // Track user journey step
            RUMMetricsService.trackUserJourney(
              journeyStep: 'email_validation_success',
              screen: 'email_screen',
              timeOnScreen: _screenStopwatch.elapsed,
              additionalData: {
                'email': viewModel.credentials.email,
                'email_length': viewModel.credentials.email.length,
                'navigation_to': 'password_screen',
              },
            );

            Navigator.pushNamed(context, '/login/password');
          }
        : null;
  }
}

class EmailProviderButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const EmailProviderButton(
      {super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return buttonwidget.ButtonWidget(
      variant: buttonwidget.ButtonVariant.secondary,
      onPressed: onPressed,
      text: label,
    );
  }
}
