import 'package:flutter/material.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../shared/models/fatura_model.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../../support/utils/svg_viewer.dart';
import 'invoice_date_view_model.dart';

abstract class InvoiceDateViewModelProtocol extends ChangeNotifier {
  DateTime get date;
  String get clientName;
  String get invoiceAmount;
  DateMode get radioState;
  Fatura get invoiceResume;
  bool get isDisabledButton;

  void didTapNextStep();
  void verifyNullDatePicker(DateTime? date);
  void changeStatus(DateMode mode);
  void changeDateBilling(DateTime date);
}

class InvoiceDateView<ViewModel extends InvoiceDateViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const InvoiceDateView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: 'Emitir Nota Fiscal',
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Text(
                'Escolha uma data que deseja faturar',
                style: AppFonts.golosTextSemiBold(16, AppColors.black),
              ),
            ),
            // TODO : Componentizar
            Row(
              children: [
                const SvgViewer(assetPath: Constants.icCompanyPath),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(
                    viewModel.clientName,
                    overflow: TextOverflow.ellipsis,
                    style: AppFonts.golosTextRegular(14, AppColors.black),
                  ),
                )
              ],
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                const SvgViewer(
                  assetPath: Constants.icCoinValuePath,
                  colorFilter: ColorFilter.mode(AppColors.blueHight, BlendMode.srcIn),
                ),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(
                    viewModel.invoiceAmount,
                    overflow: TextOverflow.ellipsis,
                    style: AppFonts.golosTextRegular(14, AppColors.black),
                  ),
                )
              ],
            ),
            const SizedBox(height: 32),
            AnimatedBuilder(
              animation: viewModel,
              builder: (_, __) {
                return Column(
                  children: [
                    InkWell(
                      onTap: () {
                        viewModel.changeDateBilling(DateTime.now());
                      },
                      child: Container(
                        height: 56,
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.lightGrey02.withOpacity(0.3)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Container(
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  color: AppColors.blueHight.withOpacity(0.05),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: const Center(
                                  child: SvgViewer(assetPath: Constants.icCompanyPath),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Text(
                                'Faturar agora',
                                style: AppFonts.golosTextMedium(14, AppColors.black),
                              ),
                              const Spacer(),
                              Radio<DateMode>(
                                value: DateMode.now,
                                groupValue: viewModel.radioState,
                                onChanged: (dateMode) async {
                                  viewModel.changeStatus(dateMode!);
                                  viewModel.changeDateBilling(DateTime.now());
                                },
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    InkWell(
                      onTap: () async {
                        await _showPicker(context).then((date) => viewModel.verifyNullDatePicker(date));
                      },
                      child: Container(
                        height: 56,
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.lightGrey02.withOpacity(0.3)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Container(
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  color: AppColors.blueHight.withOpacity(0.05),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: const Center(
                                  child: SvgViewer(
                                    assetPath: Constants.icCalendarPath,
                                    colorFilter: ColorFilter.mode(AppColors.blueHight, BlendMode.srcIn),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Text(
                                'Escolher data',
                                style: AppFonts.golosTextMedium(14, AppColors.black),
                              ),
                              const Spacer(),
                              Radio<DateMode>(
                                value: DateMode.future,
                                groupValue: viewModel.radioState,
                                onChanged: (dateMode) async {
                                  await _showPicker(context).then((date) => viewModel.verifyNullDatePicker(date));
                                },
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            const Spacer(),
            SafeArea(
              child: AnimatedBuilder(
                animation: viewModel,
                builder: (_, __) {
                  return RoundedButton(
                    flat: true,
                    flatColor: AppColors.green,
                    flatBorderColor: AppColors.green,
                    disabled: viewModel.isDisabledButton,
                    onPressed: viewModel.didTapNextStep,
                    label: l10n.invoiceAmountContinueInputTitle,
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Future<DateTime> _showPicker(BuildContext context) async {
    final date = await showDatePicker(
      locale: const Locale('pt'),
      context: context,
      lastDate: DateTime(2030),
      firstDate: DateTime.now(),
      initialDate: DateTime.now(),
    );
    return date!;
  }
}

// class BillingType extends StatelessWidget {
//   const BillingType({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: () => viewModel.didTapService(),
//       child: Container(
//         height: 56,
//         decoration: BoxDecoration(
//           border: Border.all(color: AppColors.lightGrey02.withOpacity(0.3)),
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Row(
//             children: [
//               Container(
//                 width: 36,
//                 height: 36,
//                 decoration: BoxDecoration(
//                   color: AppColors.blueHight.withOpacity(0.05),
//                   borderRadius: BorderRadius.circular(4),
//                 ),
//                 child: Center(
//                   child: Text(
//                     viewModel.monthAbbreviation,
//                     style: AppFonts.golosTextSemiBold(12, AppColors.baseBlue01),
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 16),
//               Column(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     viewModel.serviceDate,
//                     style: AppFonts.golosTextMedium(14, AppColors.black),
//                   ),
//                   Text(
//                     viewModel.amount,
//                     style: AppFonts.golosTextMedium(12, AppColors.baseBlue01),
//                   ),
//                 ],
//               ),
//               const Spacer(),
//               Checkbox(
//                 shape: const CircleBorder(),
//                 value: viewModel.isSelected,
//                 onChanged: (_) => viewModel.didTapService(),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
