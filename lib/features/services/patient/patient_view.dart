import 'package:flutter/material.dart';

import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/localize.dart';
import '../components/service_form_step.dart';

abstract class PatientViewModelProtocol with ChangeNotifier {
  String get serviceDate;
  String get clientName;
  String get serviceType;

  void didTapNextStep();
  void updatePatientName(String? patientName);
}

class PatientView extends StatelessWidget {
  final PatientViewModelProtocol viewModel;

  const PatientView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return ServiceFormStep(
      title: l10n.patientWhichPatientLabel,
      serviceType: viewModel.serviceType,
      clientName: viewModel.clientName,
      serviceDate: viewModel.serviceDate,
      onTapContinue: viewModel.didTapNextStep,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.patientInformNamePatientLabel,
            style: AppFonts.golosTextMedium(14, AppColors.darkGrey),
          ),
          const SizedBox(height: 12),
          TextFormField(
            onChanged: viewModel.updatePatientName,
            style: AppFonts.golosTextRegular(14, AppColors.darkGrey),
            decoration: InputDecoration(
              hintText: l10n.patientWriteHereInputHint,
              hintStyle: AppFonts.golosTextRegular(14, AppColors.lightGrey04),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.lightGrey04.withAlpha(128)), // 0.5 * 255 = 127.5
                borderRadius: BorderRadius.circular(30.0),
              ),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.blueHight.withAlpha(128)), // 0.5 * 255 = 127.5
                borderRadius: BorderRadius.circular(30.0),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
