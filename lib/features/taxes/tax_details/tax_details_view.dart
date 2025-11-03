import 'package:flutter/material.dart';

import '../../../localization/localization.dart';
import '../../../models/tax.dart';
import '../../../shared/components/dots_separator.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../support/components/copy_code_area.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/svg_viewer.dart';

abstract class TaxDetailsViewModelProtocol with ChangeNotifier {
  bool get reissue;
  Tax get tax;
  String get price;
  String get issuer;
  bool get isLoading;
  String get billCode;
  String get deadline;
  bool get hasOmieCash;
  String get statusName;
  Color get statusColor;
  Color get statusNameColor;
  bool get isPending;
  bool get isExpired;
  bool get isRecalculating;

  Localization get l10n;

  void didTapPayTax();
  void didTapLetsbank();
  void didTapCopyBillCode();
  void didTapReissueBillTicket();
  void didTapGenerateBillTicket();
  void recalculateTaxes(int id);
  bool taxStatus(TaxStatus status);
}

class TaxDetailsView extends StatelessWidget {
  final TaxDetailsViewModelProtocol viewModel;

  const TaxDetailsView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: viewModel.l10n.ticketCode,
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, _) {
          if (viewModel.isLoading) return const LoadingPlaceholder();

          return Column(
            children: [
              Expanded(
                flex: 2,
                child: SingleChildScrollView(child: _buildInformations()),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Spacer(flex: 4),
                    _letsbankButtonWidget(),
                    const Spacer(),
                    _confirmPaymentWidget(),
                    const Spacer(),
                    _ticketDownload(),
                    const Spacer(),
                    _buttonTaxAction(),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildInformations() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              const SvgViewer(assetPath: Constants.icCoinValuePath, height: 24),
              const SizedBox(width: 8),
              Text(
                viewModel.l10n.value,
                style: AppFonts.golosTextRegular(14, AppColors.grey),
              ),
              const Spacer(),
              Text(
                viewModel.price,
                style: AppFonts.golosTextRegular(16, AppColors.blue01),
              ),
            ],
          ),
        ),
        const DotsSeparator(height: 1),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Row(
            children: [
              const SvgViewer(assetPath: Constants.icPaymentPath, height: 24),
              const SizedBox(width: 8),
              Text(
                viewModel.l10n.payment,
                style: AppFonts.golosTextRegular(14, AppColors.grey),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: viewModel.statusColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  viewModel.statusName,
                  style: AppFonts.golosTextMedium(
                    14,
                    viewModel.statusNameColor,
                  ),
                ),
              ),
            ],
          ),
        ),
        const Divider(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Row(
            children: [
              const SvgViewer(assetPath: Constants.icIssuerPath, height: 24),
              const SizedBox(width: 8),
              Text(
                viewModel.l10n.issuer,
                style: AppFonts.golosTextRegular(14, AppColors.grey),
              ),
              const Spacer(),
              Text(
                viewModel.issuer,
                style: AppFonts.golosTextRegular(16, AppColors.grey),
              ),
            ],
          ),
        ),
        const Divider(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Row(
            children: [
              const SvgViewer(assetPath: Constants.icCalendarPath, height: 24),
              const SizedBox(width: 8),
              Text(
                viewModel.l10n.dueDate,
                style: AppFonts.golosTextRegular(14, AppColors.grey),
              ),
              const Spacer(),
              Text(
                viewModel.deadline,
                style: AppFonts.golosTextRegular(16, AppColors.grey),
              ),
            ],
          ),
        ),
        const Divider(),
        _billCode(),
      ],
    );
  }

  Widget _letsbankButtonWidget() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.green,
          side: const BorderSide(color: AppColors.green),
        ),
        onPressed: viewModel.didTapLetsbank,
        child: Text(
          viewModel.l10n.taxPayLetsbankLabel,
          style: AppFonts.golosTextMedium(16, AppColors.white),
        ),
      ),
    ).visibility(viewModel.isPending && viewModel.hasOmieCash);
  }

  Widget _confirmPaymentWidget() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.white,
          side: const BorderSide(color: AppColors.green),
        ),
        onPressed: viewModel.didTapPayTax,
        child: Text(
          viewModel.l10n.taxConfirmPaymentLabel,
          style: AppFonts.golosTextMedium(16, AppColors.green),
        ),
      ),
    ).visibility(viewModel.isPending);
  }

  Widget _ticketDownload() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SvgViewer(assetPath: Constants.icDownloadPath),
        TextButton(
          onPressed: viewModel.didTapGenerateBillTicket,
          child: Text(
            viewModel.l10n.taxDownloadLabel,
            style: AppFonts.golosTextMedium(16, AppColors.green),
          ),
        ),
      ],
    ).visibility(viewModel.isPending);
  }

  Widget _buildCopyBillTicketLine(bool isCopyEnable) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Column(
        children: [
          Row(
            children: [
              const SvgViewer(assetPath: Constants.icCodePaymentPath),
              const SizedBox(width: 8),
              Text(
                viewModel.l10n.ticketCode,
                style: AppFonts.golosTextRegular(14, AppColors.grey),
              ),
            ],
          ),
          const SizedBox(height: 16),
          CopyBarcodeArea(
            isEnabled: isCopyEnable,
            billCode: viewModel.billCode,
            didTapCopyBillCode: viewModel.didTapCopyBillCode,
          ),
        ],
      ),
    );
  }

  Widget _billCode() {
    if (viewModel.billCode.isNotEmpty) {
      return _buildCopyBillTicketLine(viewModel.isPending);
    }
    return const SizedBox.shrink();
  }

  Widget _buttonTaxAction() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: RoundedButton(
        label: 'Recalcular Boleto',
        onPressed: () => viewModel.recalculateTaxes(viewModel.tax.id),
        flatBorderColor: AppColors.green,
        flatTextColor: AppColors.white,
        loading: viewModel.isRecalculating,
      ).visibility(viewModel.isExpired),
    );
  }
}
