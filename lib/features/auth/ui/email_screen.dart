import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../design-system/tokens.dart';
import '../view_models/login_viewmodel.dart';
import 'auth_page_scaffold.dart';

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

    return AuthPageScaffold(
        onBack: () => Navigator.pushReplacementNamed(context, '/welcome'),
        resizeToAvoidBottomInset: true,
        floatingActionButton: IconButton.filled(
          color: Tokens.colors.brand.s500,
          icon: const Icon(Icons.arrow_forward, size: 20, color: Colors.white),
          onPressed: () {
            Navigator.pushNamed(context, '/login/password');
          },
        ),
        body: Column(
          children: [
            const AuthPageTitle(
              title: 'Digite seu e-mail',
              description:
                  'Informe seu e-mail abaixo para que a gente possa prosseguir com o cadastro ou acesso à conta.',
            ),
            const SizedBox(height: 24),
            EmailInput(
              controller: viewModel.emailController,
              focusNode: _focusNode,
              onChanged: viewModel.setEmail,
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
                    height: 32,
                    width: double.infinity,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      physics: const ClampingScrollPhysics(),
                      children: [
                        for (final provider in viewModel.emailProviders)
                          GestureDetector(
                            behavior: HitTestBehavior.translucent,
                            child: Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: EmailProviderButton(
                                label: provider,
                                onPressed: () {
                                  viewModel.setEmailProvider(provider);
                                },
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ))
          ],
        ));
  }
}

class EmailProviderButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const EmailProviderButton(
      {super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return CaveoButton(
      onPressed: onPressed,
      label: label,
      textColor: ApplicationColors.neutral500,
      backgroundColor: ApplicationColors.neutral100,
    );
  }
}
