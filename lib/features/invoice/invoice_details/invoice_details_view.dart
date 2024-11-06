import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../shared/components/dots_separator.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../components/attachment/attachment_item_view.dart';
import '../components/invoice_expanded_item/invoice_expanded_item_view.dart';
import '../components/invoice_item_details.dart';
import '../components/invoice_scaffold.dart';
import '../components/invoice_status_item/invoice_status_item_view.dart';

abstract class InvoiceDetailsViewModelProtocol with ChangeNotifier {
  double get opacity;
  String get clientName;
  String get invoiceAmount;
  String get issueDate;
  String get billingDate;
  String get invoiceDescription;
  String get submitInvoice;

  bool get isLoadingButton;
  bool get isBillingStatus;
  bool get isNotBillingStatus;
  bool get isSolicitationStatus;
  bool get isExpired;
  bool get isDuplicate;
  bool get hasService;
  bool get cancelInvoiceVisible;
  String get totalProvisionedTribute;
  bool get isFirstInvoice;

  ScrollController get scrollController;
  InvoiceStatusItemViewModelProtocol get invoiceStatusViewModel;
  InvoiceExpandedItemViewModelProtocol get selectedServicesViewModel;
  InvoiceExpandedItemViewModelProtocol get financeContactsViewModel;

  void didTapCreateInvoice();
  void didTapCancelInvoice();
  void didTapDuplicateInvoice();
  void didTapResendInvoice();
  void didTapAmount();
  void didTapDescription();
  void didTapBillingDate();
  void didTapPdfFile();
  void didTapXmlFile();
  void didTapClient();
}

class InvoiceDetailsView extends StatelessWidget {
  final InvoiceDetailsViewModelProtocol viewModel;

  const InvoiceDetailsView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return AnimatedBuilder(
      animation: viewModel,
      builder: (_, __) {
        return InvoiceScaffold(
          title: l10n.invoiceDetailsInvoiceLabel,
          invoiceStatus: Opacity(
            opacity: viewModel.opacity,
            child: InvoiceStatusItemView(
              isDuplicate: viewModel.isDuplicate,
              viewModel: viewModel.invoiceStatusViewModel,
            ),
          ),
          body: ListView(
            controller: viewModel.scrollController,
            children: [
              const SizedBox(height: 200),
              Opacity(
                opacity: _opacity,
                child: _attachmentSelectWidget(l10n),
              ),
              const DotsSeparator(height: 1),
              InvoiceItemDetails(
                title: l10n.invoiceDetailsHospitalLabel,
                subtitle: viewModel.clientName,
                iconPath: Constants.icHospitalPath,
                opacity: _opacity,
                onTap: viewModel.didTapClient,
              ),
              const Divider(),
              InvoiceExpandedItemView(
                viewModel: viewModel.financeContactsViewModel,
                opacity: _opacity,
              ),
              const Divider(),
              InvoiceExpandedItemView(
                viewModel: viewModel.selectedServicesViewModel,
                opacity: _opacity,
              ).visibility(viewModel.hasService),
              const Divider().visibility(viewModel.hasService),
              InvoiceItemDetails(
                title: l10n.invoiceDetailsAmountLabel,
                subtitle: viewModel.invoiceAmount,
                subtitleColor: AppColors.baseBlue01,
                iconPath: Constants.icPaymentPath,
                isDuplicate: viewModel.isDuplicate,
                onTap: viewModel.didTapAmount,
              ),
              const Divider(),
              InvoiceItemDetails(
                title: l10n.invoiceDetailsIssueDateLabel,
                subtitle: viewModel.issueDate,
                iconPath: Constants.icCalendarPath,
                opacity: _opacity,
              ),
              const Divider(),
              InvoiceItemDetails(
                title: l10n.invoiceDetailsBillingDateLabel,
                subtitle: viewModel.billingDate,
                iconPath: Constants.icCalendarPath,
                onTap: viewModel.didTapBillingDate,
                isDuplicate: true,
              ),
              const Divider(),
              InvoiceItemDetails(
                title: l10n.invoiceDetailsDescriptionLabel,
                iconPath: Constants.icSheetBillPath,
                opacity: _opacity,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Opacity(
                  opacity: _opacity,
                  child: Container(
                    constraints: const BoxConstraints(minHeight: 120),
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: AppColors.lightBlue,
                      borderRadius: BorderRadius.all(Radius.circular(4)),
                    ),
                    child: InkWell(
                      onTap: viewModel.didTapDescription,
                      child: Text(
                        viewModel.invoiceDescription,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 144),
            ],
          ),
          floatingActionButton: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _selectCopyInvoiceWidget(l10n),
                _selectActionButtonWidget(l10n),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _attachmentSelectWidget(Localization l10n) {
    if (!viewModel.isBillingStatus) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          AttachmentItemView(
            onTap: viewModel.didTapPdfFile,
            iconPath: Constants.icPdfPath,
            label: l10n.defaultPdfLabel,
          ),
          AttachmentItemView(
            onTap: viewModel.didTapPdfFile,
            iconPath: Constants.icXmlPath,
            label: l10n.defaultXmlLabel,
          ),
          AttachmentItemView(
            onTap: viewModel.didTapPdfFile,
            iconPath: Constants.icResendPath,
            label: l10n.defaultResendLabel,
          ),
        ],
      ),
    );
  }

  Widget _selectActionButtonWidget(Localization l10n) {
    if (viewModel.isNotBillingStatus || viewModel.isDuplicate) {
      return RoundedButton(
        loading: viewModel.isLoadingButton,
        disabled: viewModel.isLoadingButton,
        label: viewModel.submitInvoice,
        onPressed: viewModel.didTapCreateInvoice,
      );
    }

    if (viewModel.isSolicitationStatus || viewModel.isBillingStatus) {
      return RoundedButton(
        flatColor: _colorRoundedButtonHelper,
        flatBorderColor: _colorRoundedButtonHelper,
        onPressed: viewModel.didTapCancelInvoice,
        label: l10n.cancelRequestInputTitle,
      ).visibility(viewModel.cancelInvoiceVisible);
    }

    return const SizedBox.shrink();
  }

  Widget _selectCopyInvoiceWidget(Localization l10n) {
    if (viewModel.isDuplicate) return const SizedBox.shrink();

    if (!viewModel.isBillingStatus && !viewModel.isSolicitationStatus) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: RoundedButton(
        flatTextColor: AppColors.white,
        flatBorderColor: AppColors.white,
        onPressed: viewModel.didTapDuplicateInvoice,
        label: l10n.invoiceDetailsDuplicateInputTitle,
        leftIcon: const Icon(FontAwesomeIcons.clone, size: 16),
      ),
    );
  }

  Color get _colorRoundedButtonHelper {
    return viewModel.isExpired && viewModel.isBillingStatus ? AppColors.lightGrey : AppColors.lightRed;
  }

  double get _opacity => viewModel.isDuplicate ? 0.4 : 1;
}
