import 'package:flutter/material.dart';

import '../../../shared/components/dots_separator.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/constants.dart';
import '../components/invoice_expanded_item/invoice_expanded_item_view.dart';
import '../components/invoice_item_details.dart';
import '../components/invoice_scaffold.dart';

abstract class InvoiceDetailsViewModelProtocol with ChangeNotifier {
  String get clientName;
  String get invoiceAmount;
  String get issueDate;
  String get billingDate;
  String get invoiceDescription;
  String get invoiceStatus;
  String get invoiceMessage;
  String get iconPathStatus;
  IconData get iconData;
  Color get iconColor;
  double get opacity;
  bool get isLoadingButton;
  bool get hasBilling;
  bool get hasSolicitation;
  ScrollController get scrollController;
  InvoiceExpandedItemViewModelProtocol get selectedServicesViewModel;
  InvoiceExpandedItemViewModelProtocol get financeContactsViewModel;

  void didTapCreateInvoice();
  void didTapCancelInvoice();
  void didTapDuplicateInvoice();
}

class InvoiceDetailsView extends StatelessWidget {
  final InvoiceDetailsViewModelProtocol viewModel;

  const InvoiceDetailsView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return InvoiceScaffold(
      title: 'Detalhes da Nota Fiscal',
      invoiceStatus: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return Opacity(
            opacity: viewModel.opacity,
            child: Column(
              children: [
                const SizedBox(height: 68),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    const Icon(
                      Icons.circle,
                      size: 62,
                      color: ApplicationColors.white,
                    ),
                    Icon(
                      viewModel.iconData,
                      color: viewModel.iconColor,
                      size: 44,
                    ),
                  ],
                ),
                Text(
                  viewModel.invoiceStatus,
                  style: AppFonts.golosTextRegular(18, AppColors.darkGrey04),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    viewModel.invoiceMessage,
                    style: AppFonts.golosTextRegular(12, AppColors.lightGrey),
                  ),
                ),
              ],
            ),
          );
        },
      ),
      body: ListView(
        controller: viewModel.scrollController,
        children: [
          const SizedBox(height: 200),
          const DotsSeparator(height: 1),
          InvoiceItemDetails(
            title: 'Hospital',
            subtitle: viewModel.clientName,
            iconPath: Constants.icHospitalPath,
          ),
          const Divider(),
          InvoiceExpandedItemView(
            viewModel: viewModel.financeContactsViewModel,
          ),
          const Divider(),
          InvoiceExpandedItemView(
            viewModel: viewModel.selectedServicesViewModel,
          ),
          const Divider(),
          InvoiceItemDetails(
            title: 'Valor',
            subtitle: viewModel.invoiceAmount,
            subtitleColor: AppColors.baseBlue01,
            iconPath: Constants.icPaymentPath,
          ),
          const Divider(),
          InvoiceItemDetails(
            title: 'Data de emissão',
            subtitle: viewModel.issueDate,
            iconPath: Constants.icCalendarPath,
          ),
          const Divider(),
          InvoiceItemDetails(
            title: 'Data de faturamento',
            subtitle: viewModel.billingDate,
            iconPath: Constants.icCalendarPath,
          ),
          const Divider(),
          const InvoiceItemDetails(
            title: 'Descrição',
            iconPath: Constants.icSheetBillPath,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              constraints: const BoxConstraints(minHeight: 120),
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                color: AppColors.lightBlue,
                borderRadius: BorderRadius.all(Radius.circular(4)),
              ),
              child: Text(viewModel.invoiceDescription),
            ),
          ),
          const SizedBox(height: 120),
        ],
      ),
      floatingActionButton: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _selectButton(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _selectButton() {
    if (viewModel.hasSolicitation) return const SizedBox.shrink();

    if (viewModel.hasBilling) {
      return RoundedButton(
        flat: true,
        label: 'Cancelar solicitação',
        flatColor: AppColors.lightRed,
        onPressed: viewModel.didTapCancelInvoice,
      );
    }

    return RoundedButton(
      flat: true,
      label: 'Faturar',
      flatColor: AppColors.green,
      flatBorderColor: AppColors.green,
      loading: viewModel.isLoadingButton,
      disabled: viewModel.isLoadingButton,
      onPressed: viewModel.didTapCreateInvoice,
    );
  }
}
