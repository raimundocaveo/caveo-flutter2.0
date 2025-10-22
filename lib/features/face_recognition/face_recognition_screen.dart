import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../design-system/tokens.dart';
import '../../design-system/ui/button.dart';
import '../../support/utils/event_trigger.dart';
import 'view_model/face_recognition_view_model.dart';
import 'widgets/face_recognition_widgets.dart';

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
    EventTrigger.triggerEvent(
      event: Event.visualizou_enviar_reconhecimento_facial,
    );
  }

  void _listenable() {
    if (viewModel.faceRecognitionCommand.isSuccess) {
      Navigator.pushNamed(
        context,
        '/',
      );
    }
  }

  @override
  void dispose() {
    super.dispose();
    viewModel.faceRecognitionCommand.removeListener(_listenable);
  }

  void _onFaceReconButtonPressed() {
    EventTrigger.triggerEvent(
      event: Event.clicou_enviar_reconhecimento_facial,
    );

    viewModel.faceRecognitionCommand.execute();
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
          'Vamos fazer o reconhecimento facial para confirmar sua identidade',
          style: Tokens.typography.heading01Bold.copyWith(
            color: Tokens.colors.neutralDark.s500,
          ),
        ),
        body: const Flex(
          direction: Axis.vertical,
          children: [
            FaceRecognitionInfo(),
            SizedBox(height: 24),
            FaceRecognitionStepsWidget(),
            SizedBox(height: 62)
          ],
        ),
        bottomNavigation: SafeArea(
          minimum: const EdgeInsets.only(right: 16, left: 16, bottom: 14),
          child: ListenableBuilder(
            listenable: viewModel.faceRecognitionCommand,
            builder: (_, __) {
              return SizedBox(
                width: double.infinity,
                child: ButtonWidget(
                  isLoading: viewModel.faceRecognitionCommand.isRunning,
                  onPressed: _onFaceReconButtonPressed,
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
