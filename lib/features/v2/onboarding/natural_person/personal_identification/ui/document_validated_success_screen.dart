import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import '../../../../../../design-system/tokens.dart';
import '../../../../../../design-system/ui/button.dart';
import '../../../../../../support/utils/constants.dart';
import '../../../../../../support/utils/event_trigger.dart';
import '../../../ui/onboarding_header_widget.dart';
import '../view_models/document_validated_viewmodel.dart';
import 'document_validated_viewer_widget.dart';

class DocumentValidatedSuccessScreen extends StatefulWidget {
  const DocumentValidatedSuccessScreen({super.key});

  @override
  State<DocumentValidatedSuccessScreen> createState() =>
      _DocumentValidatedSuccessScreenState();
}

class _DocumentValidatedSuccessScreenState
    extends State<DocumentValidatedSuccessScreen> {
  late final DocumentValidatedViewModel _documentValidatedViewModel;

  @override
  void initState() {
    super.initState();

    _documentValidatedViewModel =
        Provider.of<DocumentValidatedViewModel>(context, listen: false);
    _documentValidatedViewModel.getDocumentCommand.execute();
    EventTrigger.triggerEvent(event: Event.visualizouDocumentoValidado);
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final documentValidatedViewModel =
        context.watch<DocumentValidatedViewModel>();

    void sendBackToPersonalDocuments() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          Navigator.of(context).popUntil(
            (route) => route.settings.name == '/onboarding/personal_document',
          );
        }
      });
    }

    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        sendBackToPersonalDocuments();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: OnboardingHeaderWidget(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              sendBackToPersonalDocuments();
            },
            color: Tokens.colors.brand.s900,
          ),
        ),
        body: ListenableBuilder(
          listenable: documentValidatedViewModel.getDocumentCommand,
          builder: (context, snapshot) {
            if (documentValidatedViewModel.getDocumentCommand.value.isRunning) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                    minHeight: MediaQuery.of(context).size.height),
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: Tokens.spacing.s80),
                  child: Column(
                    children: [
                      SvgPicture.asset(Constants.icUploadedFileSuccess),
                      DocumentValidatedViewerWidget(
                        front: documentValidatedViewModel.frontImageUrl(),
                        back: documentValidatedViewModel.backImageUrl(),
                        title: 'Documento validado',
                        description:
                            'Seu documento foi validado com sucesso. Você pode continuar o processo de abertura de conta.',
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
        bottomNavigationBar: SafeArea(
          minimum: EdgeInsets.only(
            bottom: Tokens.spacing.s20,
            left: Tokens.spacing.s16,
            right: Tokens.spacing.s16,
          ),
          child: ListenableBuilder(
              listenable: documentValidatedViewModel.getDocumentCommand,
              builder: (context, snapshot) {
                return ButtonWidget(
                  isDisabled:
                      documentValidatedViewModel.getDocumentCommand.value.isRunning,
                  isLoading:
                      documentValidatedViewModel.getDocumentCommand.value.isRunning,
                  onPressed: () {
                    Navigator.of(context).pushNamed(
                      '/onboarding/personal_document/face_recognition',
                    );
                  },
                  text: 'Continuar',
                );
              }),
        ),
      ),
    );
  }
}
