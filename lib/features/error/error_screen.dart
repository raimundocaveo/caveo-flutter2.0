import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';

class ErrorScreen extends StatefulWidget {
  const ErrorScreen({super.key});

  @override
  State<ErrorScreen> createState() => _ErrorScreenState();
}

class _ErrorScreenState extends State<ErrorScreen> {
  late final String title = (ModalRoute.of(context)?.settings.arguments
          as Map<String, dynamic>?)?['title'] ??
      'Não conseguimos carregar suas informações.';

  late final String message = (ModalRoute.of(context)?.settings.arguments
          as Map<String, dynamic>?)?['message'] ??
      'Verifique sua conexão com a internet e tente novamente!';

  late final VoidCallback onError = (ModalRoute.of(context)?.settings.arguments
          as Map<String, dynamic>?)?['onError'] ??
      () {
        context.pop();
      };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Tokens.colors.darkBackground.s500,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: onError,
        ),
      ),
      extendBody: true,
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: Transform.scale(
                scaleX: 2.0,
                child: ClipRect(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          center: Alignment.bottomCenter,
                          radius: 0.6,
                          colors: [
                            Tokens.colors.digitalBlue.s800,
                            Tokens.colors.darkBackground.s500,
                          ],
                          stops: const [0.0, 0.6],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),
                  Text(
                    'Ops! Algo deu errado',
                    style: Tokens.typography.display01Bold.copyWith(
                      color: Tokens.colors.neutral.s50,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    title,
                    style: Tokens.typography.paragraph01Regular.copyWith(
                      color: Tokens.colors.neutralDark.s100,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    message,
                    style: Tokens.typography.paragraph01Regular.copyWith(
                      color: Tokens.colors.neutralDark.s100,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const Spacer(),
                  SafeArea(
                    minimum: EdgeInsets.only(bottom: Tokens.spacing.s16),
                    child: ButtonWidget(
                      variant: ButtonVariant.secondary,
                      text: 'Fechar',
                      onPressed: () {
                        onError();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
