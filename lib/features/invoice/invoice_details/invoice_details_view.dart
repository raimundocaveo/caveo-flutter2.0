import 'package:flutter/material.dart';

import '../../../shared/components/previous_button.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../support/components/custom_painter/rounded_bottom_path.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/constants.dart';
import '../components/invoice_expanded_item/invoice_expanded_item_view.dart';
import '../components/invoice_item_details.dart';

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

  bool get hasBilling;
  bool get hasSolicitade;
  InvoiceExpandedItemViewModelProtocol get selectedServicesViewModel;
  InvoiceExpandedItemViewModelProtocol get financeContactsViewModel;

  void didTapCreateInvoice();
}

class InvoiceDetailsView extends StatelessWidget {
  final InvoiceDetailsViewModelProtocol viewModel;

  const InvoiceDetailsView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.blueHight,
        toolbarHeight: 0,
        automaticallyImplyLeading: false,
      ),
      body: DefaultScrollView(
        child: Stack(
          children: [
            ClipPath(
              clipper: RoundedBottomPath(curve: 20),
              child: Container(
                height: 112,
                color: ApplicationColors.blueHight,
                child: Stack(
                  alignment: Alignment.centerRight,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const PreviousButton(),
                              Text(
                                'Detalhes da Nota Fiscal',
                                style: AppFonts.golosTextMedium(16, AppColors.white),
                              ),
                              const SizedBox.square(dimension: 30)
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 80),
                Opacity(
                  opacity: 1,
                  child: Column(
                    children: [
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
                      const SizedBox(height: 12),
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
                ),
                // const Expanded(child: DotsSeparator(height: 1)),
                const Divider(),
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
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _selectButton(),
          ],
        ),
      ),
    );
  }

  Widget _selectButton() {
    if (viewModel.hasBilling) {
      return RoundedButton(
        flat: true,
        flatColor: AppColors.lightRed,
        onPressed: viewModel.didTapCreateInvoice,
        label: 'Cancelar',
      );
    }

    if (viewModel.hasSolicitade) {
      return const SizedBox.shrink();
    }

    return RoundedButton(
      flat: true,
      flatColor: AppColors.green,
      flatBorderColor: AppColors.green,
      onPressed: viewModel.didTapCreateInvoice,
      label: 'Faturar',
    );
  }
}
