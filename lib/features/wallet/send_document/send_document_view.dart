import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../../../shared/components/gradient_button.dart';
import '../../../shared/utils/gradients.dart';
import '../../../support/components/upload_file_field.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/localize.dart';
import '../../onboarding/components/form_text_field.dart';
import '../../onboarding/components/selectable_anwser.dart';

abstract class SendDocumentViewModelProtocol with ChangeNotifier {
  bool get hasSend;
  bool get isLoadingButton;
  String get groupValue;
  bool get isDisabledButton;
  TextEditingController get controller;

  void didTapUploadFile();
  void didTapAddDocument();
  void radioChange(String? value);
  void updateFileName(String fileName);
}

class SendDocumentView extends StatelessWidget {
  final SendDocumentViewModelProtocol viewModel;

  const SendDocumentView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.addDocumentLabel),
        flexibleSpace: Container(
          decoration: CaveoGradients.baseGradient(context),
        ),
      ),
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 28),
                  child: UploadFileField(
                    height: 230,
                    isLoading: false,
                    hasSendFile: viewModel.hasSend,
                    onTap: viewModel.didTapUploadFile,
                  ),
                ),
                Text(
                  l10n.informDocumentName,
                  style: ApplicationTypography.poppinsSemiBold(16, ApplicationColors.darkGrey),
                ),
                const SizedBox(height: 26),
                FormTextField(
                  controller: viewModel.controller,
                  onChange: viewModel.updateFileName,
                ),
                const SizedBox(height: 26),
                Text(
                  l10n.whatTypOfDocumentLabel,
                  style: ApplicationTypography.poppinsSemiBold(16, ApplicationColors.darkGrey),
                ),
                const SizedBox(height: 24),
                SelectableAnwser(
                  onChange: viewModel.radioChange,
                  groupValue: viewModel.groupValue,
                  label: l10n.personalDocumentLabel,
                  radioValue: l10n.personalDocumentLabel,
                  selectBoolean: l10n.personalDocumentLabel == viewModel.groupValue,
                ),
                const SizedBox(height: 16),
                SelectableAnwser(
                  onChange: viewModel.radioChange,
                  label: l10n.companyDocumentLabel,
                  groupValue: viewModel.groupValue,
                  radioValue: l10n.companyDocumentLabel,
                  selectBoolean: l10n.companyDocumentLabel == viewModel.groupValue,
                ),
                const SizedBox(height: 44),
                SafeArea(
                  child: GradientButton(
                    onPressed: viewModel.didTapAddDocument,
                    borderRadius: BorderRadius.circular(32),
                    startColor: ApplicationColors.baseBlue01,
                    endColor: ApplicationColors.baseBlue02,
                    disabled: viewModel.isDisabledButton,
                    child: _selectChildWidget(),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _selectChildWidget() {
    if (viewModel.isLoadingButton) {
      return FittedBox(
        child: SpinKitThreeBounce(size: 28, color: ApplicationColors.white.withAlpha(100)),
      );
    }

    return Text(
      Localize.instance.l10n.addLabel,
      style: ApplicationTypography.poppinsSemiBold(
        18,
        ApplicationColors.white,
      ),
    );
  }
}
