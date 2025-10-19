import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../design-system/tokens.dart';
import '../../../design-system/ui/button.dart';
import '../../../design-system/ui/text_input/underline_text_input.dart';
import '../../../shared/services/rum/rum_metrics_service.dart';
import '../view_models/login_viewmodel.dart';
import 'auth_page_scaffold.dart';
import 'auth_page_title.dart';

class PasswordScreen extends StatefulWidget {
  const PasswordScreen({super.key});

  @override
  State<PasswordScreen> createState() => _PasswordScreenState();
}

class _PasswordScreenState extends State<PasswordScreen> {
  final FocusNode _focusNode = FocusNode();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isObscured = true;
  late LoginViewModel viewModel;
  final ValueNotifier<String?> loginError = ValueNotifier<String?>(null);
  late VoidCallback _loginListener;
  late final DateTime _screenStartTime;
  late final Stopwatch _screenStopwatch;

  @override
  void initState() {
    super.initState();
    _screenStartTime = DateTime.now();
    _screenStopwatch = Stopwatch()..start();

    _focusNode.requestFocus();
    viewModel = Provider.of<LoginViewModel>(context, listen: false);

    _loginListener = () {
      _listenable();
    };
    viewModel.logginCommand.addListener(_loginListener);
    viewModel.logginCommand.reset();

    // Track screen performance
    RUMMetricsService.trackScreenPerformance(
      screenName: 'password_screen',
      loadTime: Duration.zero, // Will be updated in build
      renderTime: Duration.zero, // Will be updated in build
    );
  }

  @override
  void dispose() {
    viewModel.logginCommand.removeListener(_loginListener);
    _focusNode.dispose();

    // Track user journey when leaving screen
    final timeOnScreen = _screenStopwatch.elapsed;
    RUMMetricsService.trackUserJourney(
      journeyStep: 'password_input_completed',
      screen: 'password_screen',
      timeOnScreen: timeOnScreen,
      additionalData: {
        'screen_duration_ms': timeOnScreen.inMilliseconds,
        'screen_exit_time': DateTime.now().toIso8601String(),
        'has_password': viewModel.credentials.password.isNotEmpty,
      },
    );

    super.dispose();
  }

  Future<void> _listenable() async {
    if (viewModel.logginCommand.isFailure) {
      loginError.value = 'E-mail ou senha inválidos';

      // Track login error
      RUMMetricsService.trackError(
        errorType: 'login_failure',
        errorMessage: 'E-mail ou senha inválidos',
        screen: 'password_screen',
        additionalData: {
          'email': viewModel.credentials.email,
          'has_password': viewModel.credentials.password.isNotEmpty,
          'time_on_screen_ms': _screenStopwatch.elapsed.inMilliseconds,
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<LoginViewModel>();

    // Track screen render performance
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final renderTime = _screenStopwatch.elapsed;
      RUMMetricsService.trackScreenPerformance(
        screenName: 'password_screen',
        loadTime: DateTime.now().difference(_screenStartTime),
        renderTime: renderTime,
        additionalData: {
          'widget_count': 1, // Basic widget count
          'has_email': viewModel.credentials.email.isNotEmpty,
          'has_password': viewModel.credentials.password.isNotEmpty,
        },
      );
    });

    return AuthPageScaffold(
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AuthPageTitle(
              title: 'Digite sua senha de acesso ao aplicativo',
            ),
            const SizedBox(height: 24),
            ValueListenableBuilder(
              valueListenable: loginError,
              builder: (context, value, child) => UnderlineTextInput(
                hintText: 'Senha de acesso',
                focusNode: _focusNode,
                errorText: loginError.value,
                error: loginError.value != null,
                controller: viewModel.passwordController,
                onChanged: viewModel.setPassword,
                validator: viewModel.credentialsValidation
                    .byField(viewModel.credentials, 'password'),
                keyboardType: TextInputType.visiblePassword,
                onTapIcon: () {
                  setState(() {
                    _isObscured = !_isObscured;
                  });
                },
                rightIcon: Icon(
                  _isObscured
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: Tokens.colors.neutral.s400,
                  size: 24,
                ),
                obscureText: _isObscured,
              ),
            ),
            const SizedBox(height: 10),
            const _ForgotPassword(),
          ],
        ),
      ),
      footer: ListenableBuilder(
          listenable: viewModel.logginCommand,
          builder: (context, _) {
            return ButtonWidget(
              isLoading: viewModel.logginCommand.isRunning,
              onPressed: () async {
                if (_formKey.currentState!.validate()) {
                  // Track login attempt
                  RUMMetricsService.trackUserJourney(
                    journeyStep: 'login_attempt',
                    screen: 'password_screen',
                    timeOnScreen: _screenStopwatch.elapsed,
                    additionalData: {
                      'email': viewModel.credentials.email,
                      'has_password': viewModel.credentials.password.isNotEmpty,
                      'password_length': viewModel.credentials.password.length,
                    },
                  );

                  await viewModel.logginCommand.execute(
                    viewModel.credentials,
                  );
                }
              },
              isDisabled: viewModel.logginCommand.isRunning ||
                  !viewModel.credentialsValidation
                      .validate(
                        viewModel.credentials,
                      )
                      .isValid,
              variant: ButtonVariant.success,
              text: 'Entrar',
            );
          }),
    );
  }
}

class _ForgotPassword extends StatelessWidget {
  const _ForgotPassword();

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, '/forgot-password', arguments: {
          'email': context.read<LoginViewModel>().credentials.email,
        });
      },
      child: RichText(
        text: TextSpan(
          text: 'Esqueci minha senha',
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 14,
            height: 20 / 14,
            color: Tokens.colors.brand.s500,
          ),
        ),
      ),
    );
  }
}
