import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../shared/utils/tipo_icon_map.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import 'components/service_review_item.dart';

abstract class ServiceReviewViewModelProtocol with ChangeNotifier {
  bool get editMode;
  String get date;
  String get hospital;
  String? get serviceDescription;
  String? get serviceType;
  String? get serviceColor;
  String? get patient;
  String? get observations;
  String? get status;
  String? get price;
  RoundedButton get confirmButton;
  Localization get l10n;
}

class ServiceReviewView extends StatelessWidget {
  final ServiceReviewViewModelProtocol viewModel;
  const ServiceReviewView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: viewModel.l10n.homeViewServicesLabel,
      floatingActionButton: viewModel.confirmButton,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
        child: AnimatedBuilder(
          animation: viewModel,
          builder: (_, __) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  viewModel.l10n.defaultSummaryTitle,
                  style: AppFonts.golosTextRegular(18, AppColors.black),
                ),
                const SizedBox(height: 4),
                ServiceReviewItem(
                  title: viewModel.l10n.defaultDateLabel,
                  content: viewModel.date,
                  iconPath: Constants.icCalendarPath,
                ),
                ServiceReviewItem(
                  title: viewModel.l10n.defaultHospitalLabel,
                  content: viewModel.hospital,
                  iconPath: Constants.icBuildingPath,
                ),
                ServiceReviewItem(
                  title: viewModel.l10n.serviceDescriptionServiceTitle,
                  content: viewModel.serviceDescription,
                  iconPath: Constants.icCodePaymentPath,
                ),
                ServiceReviewItem(
                  title: viewModel.l10n.serviceTypeLabel,
                  content: viewModel.serviceType,
                  iconData: TipoIcons.icon[viewModel.serviceType],
                ),
                ServiceReviewItem(
                  title: viewModel.l10n.defaultObservationsLabel,
                  iconPath: Constants.icDocumentPath,
                  content: viewModel.observations,
                ),
                ServiceReviewItem(
                  title: viewModel.l10n.defaultPatientLabel,
                  iconPath: Constants.icProfilePath,
                  content: viewModel.patient,
                ),
                ServiceReviewItem(
                  title: viewModel.l10n.defaultPriceLabel,
                  iconPath: Constants.icBankMoneyPath,
                  content: viewModel.price,
                ),
                ServiceReviewItem(
                  title: viewModel.l10n.serviceColorLabel,
                  color: viewModel.serviceColor,
                  iconPath: Constants.icCalendarPath,
                ),
                ServiceReviewItem(
                  title: viewModel.l10n.serviceStatusLabel,
                  iconPath: Constants.icClockPath,
                  content: viewModel.status,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
