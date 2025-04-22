import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../../design-system/tokens.dart';
import '../../../../../../design-system/ui/button.dart';
import '../../../ui/onboarding_header_widget.dart';
import '../view_models/document_validated_viewmodel.dart';
import 'document_validated_viewer_widget.dart';

class DocumentValidatedErrorScreen extends StatelessWidget {
  const DocumentValidatedErrorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: OnboardingHeaderWidget(
        leading: Icon(
          Icons.close_outlined,
          color: Tokens.colors.brand.s900,
        ),
      ),
      body: PopScope(
        canPop: false,
        onPopInvoked: (didPop) => Navigator.of(context).pushNamedAndRemoveUntil(
          '/onboarding/personal_document',
          (route) => false,
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s16),
            child: DocumentValidatedViewerWidget(
              isSuccess: false,
              front: context.read<DocumentValidatedViewModel>().frontBase64,
              back: context.read<DocumentValidatedViewModel>().backBase64,
              title: 'Erro no documento',
              description:
                  'Seu documento foi validado com sucesso. Você pode continuar o processo de abertura de conta.',
            ),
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
            Navigator.of(context).pushNamedAndRemoveUntil(
              '/onboarding/personal_document',
              (route) => false,
            );
          },
          text: 'Fazer novamente',
        ),
      ),
    );
  }
}
