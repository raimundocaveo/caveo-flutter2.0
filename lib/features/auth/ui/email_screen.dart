import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../design-system/tokens.dart';
// import '../../../design-system/ui/button.dart';
import '../../../design-system/ui/button.dart' as buttonwidget;
import '../../../design-system/ui/text_input/outline_text_input.dart';
import '../../../design-system/ui/text_input/underline_text_input.dart';
import '../view_models/login_viewmodel.dart';
import 'auth_page_scaffold.dart';
import 'auth_page_title.dart';

class EmailScreen extends StatefulWidget {
  const EmailScreen({super.key});

  @override
  State<EmailScreen> createState() => _EmailScreenState();
}

class _EmailScreenState extends State<EmailScreen> {
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.requestFocus();
  }

  @override
  void dispose() {
    super.dispose();
    _focusNode.unfocus();
    _focusNode.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<LoginViewModel>();

    return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () =>
                Navigator.pushReplacementNamed(context, '/welcome'),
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
                  rightIcon: const Icon(Icons.close, size: 20),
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
                    ))
              ],
            ),
          ),
        ));
  }

  Function()? _validateEmail(LoginViewModel viewModel, BuildContext context) {
    return viewModel.credentialsValidation
                .byField(viewModel.credentials, 'email')() !=
            null
        ? null
        : () {
            Navigator.pushNamed(context, '/login/password');
          };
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
