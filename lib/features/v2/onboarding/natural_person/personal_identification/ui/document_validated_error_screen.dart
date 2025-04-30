import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../../design-system/tokens.dart';
import '../../../../../../design-system/ui/button.dart';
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
  }

  @override
  Widget build(BuildContext context) {
    final documentValidatedViewModel =
        context.watch<DocumentValidatedViewModel>();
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
        onPopInvoked: (didPop) => Navigator.of(context).pushReplacementNamed(
          '/onboarding/personal_document',
        ),
        child: ListenableBuilder(
            listenable: documentValidatedViewModel.getDocumentCommand,
            builder: (context, snapshot) {
              if (documentValidatedViewModel.getDocumentCommand.isRunning) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              return SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s16),
                  child: DocumentValidatedViewerWidget(
                    isSuccess: false,
                    front: null,
                    back: null,
                    title: 'Erro no documento',
                    description:
                        'Opa, houve um erro na leitura do seu documento e ele não está legível. Vamos tentar de novo? Ajuste a câmera, o enquadramento e a luz do ambiente e envie mais uma vez.',
                  ),
                ),
              );
            }),
      ),
      bottomNavigationBar: SafeArea(
        minimum: EdgeInsets.only(
          bottom: Tokens.spacing.s20,
          left: Tokens.spacing.s16,
          right: Tokens.spacing.s16,
        ),
        child: ButtonWidget(
          onPressed: () {
            Navigator.of(context).pushReplacementNamed(
              '/onboarding/personal_document',
            );
          },
          text: 'Fazer novamente',
        ),
      ),
    );
  }
}
