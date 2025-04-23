import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../design-system/tokens.dart';
import '../../ui/onboarding_button_widget.dart';
import 'face_recognition_scaffold.dart';
import 'face_recognition_steps_widget.dart';
import 'view_model/face_recognition.viewmodel.dart';

class FaceRecognitionScreen extends StatefulWidget {
  const FaceRecognitionScreen({super.key});

  @override
  State<FaceRecognitionScreen> createState() => _FaceRecognitionScreenState();
}

class _FaceRecognitionScreenState extends State<FaceRecognitionScreen> {
  late FaceRecognitionViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = Provider.of<FaceRecognitionViewModel>(context, listen: false);

    viewModel.faceRecognitionCommand.addListener(_listenable);
  }

  void _listenable() {
    if (viewModel.faceRecognitionCommand.isSuccess) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        '/onboarding/personal_document/resume',
        (route) => false,
      );
    }

    if (viewModel.faceRecognitionCommand.isFailure) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        '/onboarding/personal_document/face_recognition/error',
        (route) => false,
      );
    }
  }

  @override
  void dispose() {
    viewModel.faceRecognitionCommand.removeListener(_listenable);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<FaceRecognitionViewModel>();

    return PopScope(
      onPopInvoked: (_) {
        Navigator.canPop(context);
      },
      child: FaceRecognitionScaffoldWidget(
        title: Text(
          'Vamos fazer o reconhecimento facial\npara confirmar sua identidade',
          style: Tokens.typography.heading01Bold,
        ),
        body: const Flex(
          direction: Axis.vertical,
          children: [
            FaceRecognitionInfo(),
            SizedBox(height: 24),
            FaceRecognitionStepsWidget()
          ],
        ),
        bottomNavigation: SafeArea(
          minimum: const EdgeInsets.only(right: 16, left: 16, bottom: 14),
          child: ListenableBuilder(
            listenable: viewModel.faceRecognitionCommand,
            builder: (_, __) {
              return SizedBox(
                width: double.infinity,
                child: OnboardingButtonWidget(
                  isLoading: viewModel.faceRecognitionCommand.isRunning,
                  onPressed: () {
                    viewModel.faceRecognitionCommand.execute();
                  },
                  text: 'Continuar',
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class FaceRecognitionInfo extends StatelessWidget {
  const FaceRecognitionInfo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Tokens.colors.brand.s300,
        borderRadius: BorderRadius.circular(20),
      ),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.4,
        width: double.infinity,
        child: Center(
          child: Icon(
            Icons.face,
            size: 160,
            color: Tokens.colors.neutral.s50,
          ),
        ),
      ),
    );
  }
}
