import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../../design-system/tokens.dart';
import '../../../../../../support/utils/constants.dart';
import '../view_models/personal_identification_viewmodel.dart';
import 'document_scanner_widget.dart';

class PersonalDocumentValidatingScreen extends StatefulWidget {
  const PersonalDocumentValidatingScreen({super.key});

  @override
  State<PersonalDocumentValidatingScreen> createState() =>
      _PersonalDocumentValidatingScreenState();
}

class _PersonalDocumentValidatingScreenState
    extends State<PersonalDocumentValidatingScreen> {
  late PersonalIdentificationViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = context.read<PersonalIdentificationViewModel>();
    viewModel.validatingFileCommand.addListener(_listenable);
    viewModel.validatingFileCommand.execute();
  }

  void _listenable() {
    if (viewModel.validatingFileCommand.value.isSuccess) {
      Navigator.of(context).pushNamed(
        '/onboarding/personal_document/validating/success',
      );
    }

    if (viewModel.validatingFileCommand.value.isFailure) {
      Navigator.of(context).pushNamed(
        '/onboarding/personal_document/validating/error',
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
