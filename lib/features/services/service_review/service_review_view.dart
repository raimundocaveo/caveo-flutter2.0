import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../shared/models/servico_model.dart';
import '../../../shared/utils/tipo_icon_map.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import 'components/service_review_item.dart';

abstract class ServiceReviewViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  bool get isDeleteLoading;
  bool get isEditable;
  bool get editMode;
  bool get hasInvoice;
  String get date;
  String get hospital;
  String? get serviceDescription;
  String? get serviceType;
  String? get serviceColor;
  String? get patient;
  String? get observations;
  String? get status;
  String? get price;
  String get statusLabel;
  Localization get l10n;

  void didTapChangeDate();
  void didTapChangeHospital();
  void didTapChangeStatus(ServicoStatus status);
  void didChangeDescription(String description);
  void didChangeObservations(String observations);
  void didChangePatient(String patient);
  void didChangePrice(String price);
  void didTapChangeColor();
  void enableEditMode();
  void registerService();
  void deleteService();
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
          floatingActionButton: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              _statusButtons,
              const SizedBox(height: 8),
              _confirmButton,
              const SizedBox(height: 8),
              _deleteButton,
            ],
          ),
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
                  const SizedBox(height: 12),
                  _statusWidget,
                  const SizedBox(height: 160)
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget get _statusWidget {
    if (viewModel.statusLabel.isEmpty) return const SizedBox.shrink();

    return Chip(
      backgroundColor: _statusColor,
      label: Text(
        viewModel.statusLabel,
        style: AppFonts.golosTextMedium(16, AppColors.white),
      ),
    );
  }

  Color get _statusColor {
    if (viewModel.status == ServicoStatus.NAO_PRESTADO.name) {
      return AppColors.lightRed;
    }
    return AppColors.baseBlue02;
  }

  Widget get _confirmButton {
    if (viewModel.hasInvoice) {
      return const SizedBox.shrink();
    }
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

  Widget get _deleteButton {
    if (viewModel.hasInvoice || viewModel.editMode || !viewModel.isEditable) {
      return const SizedBox.shrink();
    }

    return RoundedButton(
      loading: viewModel.isDeleteLoading,
      label: viewModel.l10n.serviceDeleteInputTitle,
      flatColor: AppColors.lightRed,
      flatBorderColor: AppColors.lightRed,
      flatTextColor: AppColors.white,
      onPressed: viewModel.deleteService,
    );
  }

  Widget get _statusButtons {
    if (viewModel.status != ServicoStatus.PREVISTO.name) {
      return const SizedBox.shrink();
    }

    final l10n = viewModel.l10n;
    return Row(
      children: [
        Expanded(
          child: RoundedButton(
            label: l10n.serviceNotRealizedInputTitle,
            flatColor: AppColors.lightRed,
            flatBorderColor: AppColors.lightRed,
            flatTextColor: AppColors.white,
            onPressed: () {
              viewModel.didTapChangeStatus(ServicoStatus.NAO_PRESTADO);
            },
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: RoundedButton(
            label: l10n.serviceRealizedInputTitle,
            onPressed: () {
              viewModel.didTapChangeStatus(ServicoStatus.NAO_FATURADO);
            },
          ),
        ),
      ],
    );
  }
}
