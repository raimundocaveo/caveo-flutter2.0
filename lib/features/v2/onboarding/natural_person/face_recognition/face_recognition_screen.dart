import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:result_command/result_command.dart';

import '../../../../../config/router/routes/onboarding_routes.dart';
import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/button.dart';
import '../../../../../shared/services/logger/logger.dart';
import '../../../../../support/utils/event_trigger.dart';
import '../personal_identification/domain/entities/personal_identification_model.dart';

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

  late PersonalIdentificationModel personalIdentificationModel;

  @override
  void initState() {
    super.initState();

    LoggerService.info(
      'Tela de reconhecimento facial inicializada',
      metadata: const LoggerMetadata(
        resource: 'FaceRecognitionScreenV2',
        additionalData: {'action': 'screen_init'},
      ),
    );

    viewModel = Provider.of<FaceRecognitionViewModel>(context, listen: false);

    personalIdentificationModel = Provider.of<PersonalIdentificationModel>(
      context,
      listen: false,
    );
    viewModel.faceRecognitionCommand.addListener(_listenable);
    EventTrigger.triggerEvent(
      event: Event.visualizouEnviarReconhecimentoFacial,
    );
  }

  void _listenable() {
    if (viewModel.faceRecognitionCommand.value.isSuccess) {
      LoggerService.info(
        'Reconhecimento facial realizado com sucesso',
        metadata: const LoggerMetadata(
          resource: 'FaceRecognitionScreenV2',
          additionalData: {'action': 'face_recognition'},
        ),
      );

      const PersonalResumeRoute().push(context);
    } else if (viewModel.faceRecognitionCommand.value.isFailure) {
      LoggerService.error(
        'Erro no reconhecimento facial',
        error: viewModel.faceRecognitionCommand.value as FailureCommand,
        metadata: const LoggerMetadata(
          resource: 'FaceRecognitionScreenV2',
          additionalData: {'action': 'face_recognition'},
        ),
      );
    }
  }

  @override
  void dispose() {
    super.dispose();
    viewModel.faceRecognitionCommand.removeListener(_listenable);
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<FaceRecognitionViewModel>();

    return PopScope(
      onPopInvokedWithResult: (_, _) {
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
            SizedBox(height: 62),
          ],
        ),
        bottomNavigation: SafeArea(
          minimum: const EdgeInsets.only(right: 16, left: 16, bottom: 14),
          child: ListenableBuilder(
            listenable: viewModel.faceRecognitionCommand,
            builder: (_, _) {
              return SizedBox(
                width: double.infinity,
                child: ButtonWidget(
                  isLoading: viewModel.faceRecognitionCommand.value.isRunning,
                  onPressed: () {
                    EventTrigger.triggerEvent(
                      event: Event.clicouEnviarReconhecimentoFacial,
                    );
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
  const FaceRecognitionInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Tokens.colors.darkBackground.s500,
        borderRadius: BorderRadius.circular(20),
      ),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.4,
        width: double.infinity,
        child: Center(
          child: Icon(Icons.face, size: 160, color: Tokens.colors.neutral.s50),
        ),
      ),
    );
  }
}
