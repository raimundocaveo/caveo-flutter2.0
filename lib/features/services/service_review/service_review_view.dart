import 'package:flutter/material.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../shared/utils/tipo_icon_map.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import 'components/service_review_item.dart';

abstract class ServiceReviewViewModelProtocol {
  String get date;
  String get hospital;
  String? get serviceDescription;
  String? get serviceType;
  String? get serviceColor;
  String? get patient;
  String? get observations;
  String? get status;
  String? get price;
}

class ServiceReviewView extends StatelessWidget {
  final ServiceReviewViewModelProtocol viewModel;
  const ServiceReviewView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;
    return DefaultNewScaffold(
      title: l10n.homeViewServicesLabel,
      floatingActionButton: RoundedButton(
        label: 'Continuar',
        onPressed: () => {/* TODO: Onpressed */},
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.defaultSummaryTitle,
              style: AppFonts.golosTextRegular(18, AppColors.black),
            ),
            const SizedBox(height: 4),
            ServiceReviewItem(
              title: l10n.defaultDateLabel,
              content: viewModel.date,
              iconPath: Constants.icCalendarPath,
            ),
            ServiceReviewItem(
              title: l10n.defaultHospitalLabel,
              content: viewModel.hospital,
              iconPath: Constants.icBuildingPath,
            ),
            ServiceReviewItem(
              title: l10n.serviceDescriptionServiceTitle,
              content: viewModel.serviceDescription,
              iconPath: Constants.icCodePaymentPath,
            ),
            ServiceReviewItem(
              title: l10n.serviceTypeLabel,
              content: viewModel.serviceType,
              iconData: TipoIcons.icon[viewModel.serviceType],
            ),
            ServiceReviewItem(
              title: l10n.defaultObservationsLabel,
              iconPath: Constants.icDocumentPath,
              content: viewModel.observations,
            ),
            ServiceReviewItem(
              title: l10n.defaultPatientLabel,
              iconPath: Constants.icProfilePath,
              content: viewModel.patient,
            ),
            ServiceReviewItem(
              title: l10n.defaultPriceLabel,
              iconPath: Constants.icBankMoneyPath,
              content: viewModel.price,
            ),
            ServiceReviewItem(
              title: l10n.serviceColorLabel,
              color: viewModel.serviceColor,
              iconPath: Constants.icCalendarPath,
            ),
            ServiceReviewItem(
              title: l10n.serviceStatusLabel,
              iconPath: Constants.icSuccessInvoicingPath,
              content: viewModel.status,
            ),
          ],
        ),
      ),
    );
  }
}
