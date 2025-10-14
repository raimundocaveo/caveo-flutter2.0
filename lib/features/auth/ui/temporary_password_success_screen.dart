import 'package:flutter/material.dart';

import '../../../design-system/tokens.dart';
import '../../../design-system/ui/button.dart';

class TemporaryPasswordSuccessScreen extends StatefulWidget {
  final String? email;

  const TemporaryPasswordSuccessScreen({Key? key, required this.email})
      : super(key: key);

  @override
  State<TemporaryPasswordSuccessScreen> createState() =>
      _TemporaryPasswordSuccessScreenState();
}

class _TemporaryPasswordSuccessScreenState
    extends State<TemporaryPasswordSuccessScreen> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) {
          Navigator.popUntil(
            context,
            (route) => route.settings.name == '/login/password',
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              '/login/password',
              (route) => false,
            ),
          ),
        ),
        body: SafeArea(
          minimum: const EdgeInsets.only(bottom: 48, left: 16, right: 16),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const IconHeader(),
                  const SizedBox(height: 8),
                  const Title(),
                  const SizedBox(height: 8),
                  const SentEmailInstructions(),
                  const SizedBox(height: 24),
                  ButtonWidget(
                    text: 'Entendi',
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        '/change-password/success',
                        arguments: {
                          'email': widget.email,
                          'otp': false,
                          'isForgotPasswordLegacy': true,
                        },
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                  const DidntReceive(),
                  const SizedBox(height: 8),
                  const AboutDidntReceive(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AboutDidntReceive extends StatelessWidget {
  const AboutDidntReceive({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        text:
            'Verifique sua caixa de spam ou aguarde alguns minutos, pois às vezes o e-mail pode demorar um pouco para chegar.',
        style: Tokens.typography.paragraph01Regular.copyWith(
          color: Tokens.colors.neutral.s500,
        ),
      ),
    );
  }
}

class DidntReceive extends StatelessWidget {
  const DidntReceive({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        text: 'Não recebeu a senha temporária?',
        style: Tokens.typography.paragraph01Regular.copyWith(
          color: Tokens.colors.neutral.s900,
        ),
      ),
    );
  }
}

class Title extends StatelessWidget {
  const Title({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        text: 'Enviamos um e-mail com sua senha temporária.',
        style: Tokens.typography.heading01Regular.copyWith(
          color: Tokens.colors.neutral.s900,
        ),
      ),
    );
  }
}

class IconHeader extends StatelessWidget {
  const IconHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 96,
      height: 96,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Tokens.colors.success.s50,
      ),
      child: Icon(
        Icons.mark_email_read,
        color: Tokens.colors.success.s500,
        size: 56,
      ),
    );
  }
}

class SentEmailInstructions extends StatelessWidget {
  const SentEmailInstructions({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        text:
            'Use a senha temporária recebida no e-mail para acessar sua conta.',
        style: Tokens.typography.paragraph01Regular.copyWith(
          color: Tokens.colors.neutral.s500,
        ),
      ),
    );
  }
}
