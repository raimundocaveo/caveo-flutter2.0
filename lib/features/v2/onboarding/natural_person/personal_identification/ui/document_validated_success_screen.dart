import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../../design-system/tokens.dart';
import '../../../../../../design-system/ui/button.dart';
import '../../../ui/onboarding_header_widget.dart';
import '../view_models/document_validated_viewmodel.dart';
import 'document_validated_viewer_widget.dart';

class DocumentValidatedSuccessScreen extends StatelessWidget {
  const DocumentValidatedSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (_) {
        Navigator.pushNamed(
          context,
          '/onboarding/personal_document',
        );
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: OnboardingHeaderWidget(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pushNamed(
                context,
                '/onboarding/personal_document',
              );
            },
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s16),
            child: DocumentValidatedViewerWidget(
              front: context.read<DocumentValidatedViewModel>().frontBase64,
              back: context.read<DocumentValidatedViewModel>().backBase64,
              title: 'Documento validado com sucesso',
              description:
                  'Seu documento foi validado com sucesso. Você pode continuar o processo de abertura de conta.',
            ),
          ),
        ),
        bottomNavigationBar: SafeArea(
          minimum: EdgeInsets.only(
            bottom: Tokens.spacing.s20,
            left: Tokens.spacing.s16,
            right: Tokens.spacing.s16,
          ),
          child: ButtonWidget(
            onPressed: () {
              Navigator.of(context).pushNamed(
                '/onboarding/personal_document/face_recognition',
              );
            },
            text: 'Continuar',
          ),
        ),
      ),
    );
  }
}
