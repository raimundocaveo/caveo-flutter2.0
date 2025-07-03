import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:result_command/result_command.dart';
import '../../../design-system/tokens.dart';
import '../../../design-system/ui/button.dart';
import '../../../design-system/ui/text_input/underline_text_input.dart';
import '../../../domain/entities/user.entity.dart';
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

  @override
  void initState() {
    super.initState();
    _focusNode.requestFocus();
    viewModel = Provider.of<LoginViewModel>(context, listen: false);

    _loginListener = () {
      debugPrint('PasswordScreen: logginCommand changed');
      _listenable();
    };
    viewModel.logginCommand.addListener(_loginListener);
  }

  @override
  void dispose() {
    viewModel.logginCommand.removeListener(_loginListener);
    _focusNode.dispose();
    super.dispose();
  }

  bool _hasRedirected = false;

  Future<void> _listenable() async {
    if (_hasRedirected) return;

    if (viewModel.logginCommand.isFailure) {
      loginError.value = 'E-mail ou senha inválidos';
    }

    if (viewModel.logginCommand.isSuccess) {
      _hasRedirected = true;
      debugPrint('Login successful');
      final result =
          viewModel.logginCommand.value as SuccessCommand<LoggedUser>;

      await viewModel.redirectPageUseCase.execute(result.value);
      viewModel.logginCommand.reset();
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<LoginViewModel>();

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
                onTapIcon: () => {
                  setState(() {
                    _isObscured = !_isObscured;
                  })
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
                  await viewModel.logginCommand.execute(
                    viewModel.credentials,
                  );
                }
              },
              isDisabled: !viewModel.credentialsValidation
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
