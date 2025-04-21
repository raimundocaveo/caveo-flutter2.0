import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../../design-system/tokens.dart';
import '../../../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../../../support/utils/constants.dart';
import '../view_models/personal_identification_viewmodel.dart';
import 'document_scanner_widget.dart';

class PersonalDocumentValidating extends StatefulWidget {
  const PersonalDocumentValidating({super.key});

  @override
  State<PersonalDocumentValidating> createState() =>
      _PersonalDocumentValidatingState();
}

class _PersonalDocumentValidatingState
    extends State<PersonalDocumentValidating> {
  late PersonalIdentificationViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = context.read<PersonalIdentificationViewModel>();
    viewModel.validatingFileCommand.addListener(_listenable);
    viewModel.validatingFileCommand.execute();
  }

  void _listenable() {
    if (viewModel.validatingFileCommand.isSuccess) {
      Navigator.of(context).pushReplacementNamed(
          '/onboarding/personal_document/face_recognition');
    }

    if (viewModel.validatingFileCommand.isFailure) {
      showDefaultBottomSheet(
        isDismissible: false,
        title: 'Documento inválido',
        iconPath: Constants.icRedClosePath,
        message:
            'O documento não foi reconhecido. Tente novamente ou escolha outro documento.',
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: () {
          Navigator.of(context).pushNamedAndRemoveUntil(
              '/onboarding/personal_document', (route) => false);
        },
        height: 350,
      );
    }
  }

  @override
  void dispose() {
    viewModel.validatingFileCommand.removeListener(_listenable);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PersonalIdentificationViewModel>();
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Tokens.colors.neutral.s800,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                DocumentScannerWidget(
                  svgPath:
                      viewModel.isIdCard ? Constants.rgPath : Constants.cnhPath,
                ),
                const SizedBox(height: 24),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Aguarde um instante enquanto fazemos a leitura dos dados em seu documento...',
                      style: TextStyle(
                          color: Tokens.colors.neutral.s50,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          height: 1.25),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
