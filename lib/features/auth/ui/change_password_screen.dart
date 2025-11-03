import 'package:flutter/material.dart';

import '../../../design-system/tokens.dart';
import '../../../design-system/ui/button.dart';

class ChangePasswordScreen extends StatefulWidget {
  final String? email;
  final String? session;
  final bool? otp;
  final String? temporaryPassword;
  final bool? isNewPasswordRequired;
  const ChangePasswordScreen(
      {super.key,
      required this.email,
      required this.session,
      required this.otp,
      this.temporaryPassword,
      this.isNewPasswordRequired = false});

  @override
  ChangePasswordScreenState createState() => ChangePasswordScreenState();
}

class ChangePasswordScreenState extends State<ChangePasswordScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.isNewPasswordRequired == true) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacementNamed(
          context,
          '/change-password/success',
          arguments: {
            'otp': false,
            'email': widget.email,
            'session': widget.session,
            'temporaryPassword': widget.temporaryPassword,
            'isNewPasswordRequired': widget.isNewPasswordRequired,
          },
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isNewPasswordRequired == true) {
      return PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          if (didPop) {
            Navigator.popUntil(
              context,
              (route) => route.settings.name == '/login',
            );
          }
        },
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Navigator.pushNamedAndRemoveUntil(
                  context, '/login', (route) => false),
            ),
          ),
          body: const Center(
            child: CircularProgressIndicator(),
          ),
        ),
      );
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          Navigator.popUntil(
            context,
            (route) => route.settings.name == '/login',
          );
        }
      },
      child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Navigator.pushNamedAndRemoveUntil(
                  context, '/login', (route) => false),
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
                        text: 'Estou pronto para alterar minha senha',
                        onPressed: () => Navigator.pushReplacementNamed(
                          context,
                          '/change-password/success',
                          arguments: {
                            'otp': true,
                            'email': widget.email,
                            'session': widget.session,
                            'temporaryPassword': widget.temporaryPassword,
                            'isNewPasswordRequired':
                                widget.isNewPasswordRequired,
                          },
                        ),
                      ),
                      const SizedBox(height: 24),
                      const DidntReceive(),
                      const SizedBox(height: 8),
                      const AboutDidntReceive(),
                    ]),
              ),
            ),
          )),
    );
  }
}

class AboutDidntReceive extends StatelessWidget {
  const AboutDidntReceive({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          text:
              'Verifique sua caixa de spam ou aguarde mais alguns minutos, pois, às vezes, o e-mail pode demorar um pouco para chegar.',
          style: Tokens.typography.paragraph01Regular.copyWith(
            color: Tokens.colors.neutral.s500,
          ),
        ));
  }
}

class DidntReceive extends StatelessWidget {
  const DidntReceive({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          text: 'Ainda não o recebeu o e-mail?',
          style: Tokens.typography.paragraph01Regular.copyWith(
            color: Tokens.colors.neutral.s900,
          ),
        ));
  }
}

class Title extends StatelessWidget {
  const Title({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          text: 'Enviamos um e-mail para você redefinir sua senha.',
          style: Tokens.typography.heading01Regular.copyWith(
            color: Tokens.colors.neutral.s900,
          ),
        ));
  }
}

class IconHeader extends StatelessWidget {
  const IconHeader({
    super.key,
  });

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
        Icons.mail_outline,
        color: Tokens.colors.success.s500,
        size: 56,
      ),
    );
  }
}

class SentEmailInstructions extends StatelessWidget {
  const SentEmailInstructions({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          text:
              'Siga as instruções que enviamos para o e-mail com a redefinição da sua senha.',
          style: Tokens.typography.paragraph01Regular.copyWith(
            color: Tokens.colors.neutral.s500,
          ),
        ));
  }
}
