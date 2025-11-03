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

class DocumentValidatedErrorScreen extends StatefulWidget {
  const DocumentValidatedErrorScreen({super.key});

  @override
  State<DocumentValidatedErrorScreen> createState() =>
      _DocumentValidatedErrorScreenState();
}

class _DocumentValidatedErrorScreenState
    extends State<DocumentValidatedErrorScreen> {
  late final DocumentValidatedViewModel _documentValidatedViewModel;

  @override
  void initState() {
    super.initState();

    _documentValidatedViewModel =
        Provider.of<DocumentValidatedViewModel>(context, listen: false);
    _documentValidatedViewModel.getDocumentCommand.execute();
    EventTrigger.triggerEvent(event: Event.visualizouPaginaDocumentoErro);
  }

  @override
  Widget build(BuildContext context) {
    final documentValidatedViewModel =
        context.watch<DocumentValidatedViewModel>();
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          Navigator.of(context).popUntil(
            (route) => route.settings.name == '/onboarding/personal_document',
          );
        });
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: OnboardingHeaderWidget(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                Navigator.of(context).popUntil(
                  (route) =>
                      route.settings.name == '/onboarding/personal_document',
                );
              });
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
                        SvgPicture.asset(Constants.icUploadedFileError),
                        const DocumentValidatedViewerWidget(
                          isSuccess: false,
                          front: null,
                          title: 'Erro no documento',
                          description:
                              'Houve um erro na leitura do seu documento e não foi possível processá-lo. Por favor, envie novamente.',
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
        bottomNavigationBar: SafeArea(
          minimum: EdgeInsets.only(
            bottom: Tokens.spacing.s20,
            left: Tokens.spacing.s16,
            right: Tokens.spacing.s16,
          ),
          child: ButtonWidget(
            onPressed: () {
              Navigator.of(context).popUntil(
                (route) =>
                    route.settings.name == '/onboarding/personal_document',
              );
            },
            text: 'Fazer novamente',
          ),
        ),
      ),
    );
  }
}
