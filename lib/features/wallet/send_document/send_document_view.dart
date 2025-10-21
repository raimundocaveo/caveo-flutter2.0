import 'package:flutter/material.dart';

import '../../../design-system/ui/button.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/upload_file_field.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/localize.dart';
import '../../onboarding/components/form_text_field.dart';
import '../../onboarding/components/selectable_anwser.dart';

abstract class SendDocumentViewModelProtocol with ChangeNotifier {
  bool get hasSend;
  bool get isLoadingButton;
  String get groupValue;
  bool get isDisabledButton;
  bool get hasEnablePayslip;
  TextEditingController get controller;

  void didTapUploadFile();
  void didTapAddDocument();
  void radioChange(String? value);
  bool selectBoolean(String radioValue);
  void updateFileName(String fileName);
}

class SendDocumentView extends StatelessWidget {
  final SendDocumentViewModelProtocol viewModel;

  const SendDocumentView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;
    final textScaler = MediaQuery.textScalerOf(context);

    return DefaultNewScaffold(
      title: l10n.addDocumentLabel,
      toolbarHeight: textScaler.scale(1.0) > 1.3 ? 250 : 92,
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, _) {
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: UploadFileField(
                    height: 230,
                    isLoading: false,
                    hasSendFile: viewModel.hasSend,
                    onTap: viewModel.didTapUploadFile,
                  ),
                ),
                Text(
                  l10n.informDocumentName,
                  style: AppFonts.golosTextSemiBold(16, AppColors.darkGrey),
                ),
                const SizedBox(height: 20),
                FormTextField(
                  controller: viewModel.controller,
                  onChange: viewModel.updateFileName,
                ),
                const SizedBox(height: 26),
                Text(
                  l10n.whatTypOfDocumentLabel,
                  style: AppFonts.golosTextSemiBold(16, AppColors.darkGrey),
                ),
                const SizedBox(height: 24),
                SelectableAnwser(
                  onChange: viewModel.radioChange,
                  groupValue: viewModel.groupValue,
                  label: l10n.personalDocumentLabel,
                  radioValue: l10n.personalDocumentLabel,
                  selectBoolean: viewModel.selectBoolean(
                    l10n.personalDocumentLabel,
                  ),
                ),
                const SizedBox(
                  height: 16,
                ).visibility(viewModel.hasEnablePayslip),
                SelectableAnwser(
                  onChange: viewModel.radioChange,
                  label: l10n.walletSendDocumentsPayslipLabel,
                  groupValue: viewModel.groupValue,
                  radioValue: l10n.walletSendDocumentsPayslipLabel,
                  selectBoolean: viewModel.selectBoolean(
                    l10n.walletSendDocumentsPayslipLabel,
                  ),
                ).visibility(viewModel.hasEnablePayslip),
                const SizedBox(height: 16),
                SelectableAnwser(
                  onChange: viewModel.radioChange,
                  label: l10n.companyDocumentLabel,
                  groupValue: viewModel.groupValue,
                  radioValue: l10n.companyDocumentLabel,
                  selectBoolean: viewModel.selectBoolean(
                    l10n.companyDocumentLabel,
                  ),
                ),
                const SizedBox(height: 20),
                SafeArea(
                  child: ButtonWidget(
                    onPressed: viewModel.didTapAddDocument,
                    text: Localize.instance.l10n.addLabel,
                    isDisabled: viewModel.isDisabledButton,
                    isLoading: viewModel.isLoadingButton,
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
}
