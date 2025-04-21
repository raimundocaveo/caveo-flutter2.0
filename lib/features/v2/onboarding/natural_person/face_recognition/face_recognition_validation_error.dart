import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../design-system/tokens.dart';
import '../../ui/onboarding_header_widget.dart';
import 'view_model/face_recognition.viewmodel.dart';

class FaceRecognitionValidationError extends StatefulWidget {
  const FaceRecognitionValidationError({super.key});

  @override
  State<FaceRecognitionValidationError> createState() =>
      _FaceRecognitionValidationErrorState();
}

class _FaceRecognitionValidationErrorState
    extends State<FaceRecognitionValidationError> {
  late FaceRecognitionViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = Provider.of<FaceRecognitionViewModel>(context, listen: false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: OnboardingHeaderWidget(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            Navigator.pushNamedAndRemoveUntil(
                context,
                '/onboarding/personal_document/face_recognition',
                (route) => false);
          },
        ),
      ),
      body: SafeArea(
        minimum: const EdgeInsets.all(16.0),
        child: PopScope(
          canPop: false,
          onPopInvoked: (didPop) => didPop
              ? Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/onboarding/personal_document/face_recognition',
                  (route) => false)
              : null,
          child: Container(
            alignment: Alignment.center,
            transformAlignment: Alignment.center,
            child: Flex(
              direction: Axis.vertical,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Tokens.colors.error.s500,
                    borderRadius: BorderRadius.circular(558),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Icon(
                      Icons.person_off_outlined,
                      size: 175,
                      color: Tokens.colors.neutral.s50,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 24,
                ),
                Text(
                  'Error na verificação',
                  style: Tokens.typography.display01Bold.copyWith(
                    color: Tokens.colors.neutral.s900,
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                Text(
                  'Não foi possível validar seu documento.Tente novamente.',
                  style: Tokens.typography.paragraph01Regular.copyWith(
                    color: Tokens.colors.neutral.s500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
