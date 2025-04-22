import 'package:flutter/material.dart';
import '../../../../../../design-system/tokens.dart';
import '../../../../../../design-system/ui/button.dart';
import '../../../ui/onboarding_header_widget.dart';
import '../view_models/document_validated_success.dart';
import 'document_image_viewer.dart';

class DocumentValidatedSuccessScreen extends StatelessWidget {
  const DocumentValidatedSuccessScreen({super.key});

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
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s16),
          child: Column(
            children: [
              SizedBox(height: Tokens.spacing.s24),
              Column(
                children: [
                  AspectRatio(
                    aspectRatio: 16 / 9,
                    child: DocumentImageViewer(
                      base64: DocumentValidatedSuccess().frontBase64,
                    ),
                  ),
                  SizedBox(height: Tokens.spacing.s4),
                  AspectRatio(
                    aspectRatio: 16 / 9,
                    child: DocumentImageViewer(
                      base64: DocumentValidatedSuccess().backBase64,
                    ),
                  ),
                ],
              ),
              SizedBox(height: Tokens.spacing.s24),
              Text(
                'Documentação enviada',
                style: Tokens.typography.display01Bold.copyWith(
                  color: Tokens.colors.neutral.s900,
                ),
              ),
              SizedBox(height: Tokens.spacing.s8),
              Text(
                'Lorem ipsum dolor sit amet consectetur. Enim vel et mauris habitant fermentum libero.  Enim vel et mauris habitant.',
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.neutral.s500,
                ),
                textAlign: TextAlign.center,
              ),
            ],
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
          onPressed: () {},
          text: 'Continuar',
        ),
      ),
    );
  }
}
