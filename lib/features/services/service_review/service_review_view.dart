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
  bool get isLoading;
  bool get isEditable;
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
  Localization get l10n;

  void didTapChangeDate();
  void didTapChangeHospital();
  void didChangeDescription(String description);
  void didChangeObservations(String observations);
  void didChangePatient(String patient);
  void didChangePrice(String price);
  void didTapChangeColor();
  void enableEditMode();
  void registerService();
}

class ServiceReviewView extends StatelessWidget {
  final ServiceReviewViewModelProtocol viewModel;
  const ServiceReviewView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: viewModel,
      builder: (_, __) {
        return DefaultNewScaffold(
          autoResize: true,
          title: viewModel.l10n.homeViewServicesLabel,
          floatingActionButton: _confirmButton,
          body: Padding(
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    viewModel.l10n.defaultSummaryTitle,
                    style: AppFonts.golosTextRegular(18, AppColors.black),
                  ),
                  const SizedBox(height: 4),
                  ServiceReviewItem(
                    enabled: viewModel.editMode,
                    title: viewModel.l10n.defaultDateLabel,
                    content: viewModel.date,
                    iconPath: Constants.icCalendarPath,
                    onTap: viewModel.didTapChangeDate,
                  ),
                  ServiceReviewItem(
                    enabled: viewModel.editMode,
                    title: viewModel.l10n.defaultHospitalLabel,
                    content: viewModel.hospital,
                    iconPath: Constants.icBuildingPath,
                    onTap: viewModel.didTapChangeHospital,
                  ),
                  ServiceReviewItem(
                    enabled: viewModel.editMode,
                    title: viewModel.l10n.serviceDescriptionServiceTitle,
                    content: viewModel.serviceDescription,
                    iconPath: Constants.icCodePaymentPath,
                    onChanged: viewModel.didChangeDescription,
                  ),
                  ServiceReviewItem(
                    enabled: viewModel.editMode,
                    title: viewModel.l10n.defaultObservationsLabel,
                    iconPath: Constants.icDocumentPath,
                    content: viewModel.observations,
                    maxLines: 5,
                    onChanged: viewModel.didChangeObservations,
                  ),
                  ServiceReviewItem(
                    enabled: viewModel.editMode,
                    title: viewModel.l10n.defaultPatientLabel,
                    iconPath: Constants.icProfilePath,
                    content: viewModel.patient,
                    onChanged: viewModel.didChangePatient,
                  ),
                  ServiceReviewItem(
                    isMoneyInput: true,
                    enabled: viewModel.editMode,
                    title: viewModel.l10n.defaultPriceLabel,
                    iconPath: Constants.icBankMoneyPath,
                    content: viewModel.price,
                    onChanged: viewModel.didChangePrice,
                  ),
                  ServiceReviewItem(
                    enabled: viewModel.editMode,
                    title: viewModel.l10n.serviceColorLabel,
                    color: viewModel.serviceColor,
                    iconPath: Constants.icCalendarPath,
                    onTap: viewModel.didTapChangeColor,
                  ),
                  ServiceReviewItem(
                    enabled: false,
                    title: viewModel.l10n.serviceTypeLabel,
                    content: viewModel.serviceType,
                    iconData: TipoIcons.icon[viewModel.serviceType],
                  ),
                  ServiceReviewItem(
                    enabled: false,
                    title: viewModel.l10n.serviceStatusLabel,
                    iconPath: Constants.icClockPath,
                    content: viewModel.status,
                  ),
                  const SizedBox(height: 80)
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  RoundedButton get _confirmButton {
    if (viewModel.isEditable && !viewModel.editMode) {
      return RoundedButton(
        loading: viewModel.isLoading,
        label: viewModel.l10n.serviceEditInputTitle,
        flatBorderColor: AppColors.green,
        onPressed: viewModel.enableEditMode,
        flatTextColor: AppColors.green,
        flatColor: AppColors.white,
      );
    }
    return RoundedButton(
      loading: viewModel.isLoading,
      label: viewModel.l10n.continueButtonRegisterInputTitle,
      onPressed: viewModel.registerService,
    );
  }
}
